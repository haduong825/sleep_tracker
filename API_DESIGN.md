# API Design - Rise Sleep Tracker Clone

**Version:** 1.0  
**Date:** February 27, 2026  
**Status:** Planning Phase  
**Backend:** Supabase (PostgreSQL + Auth + Storage + Edge Functions)

---

## Table of Contents

1. [Database Schema](#database-schema)
2. [Row-Level Security (RLS) Policies](#row-level-security-rls-policies)
3. [Database Functions & Triggers](#database-functions--triggers)
4. [Edge Functions (Deno)](#edge-functions-deno)
5. [Storage Buckets](#storage-buckets)
6. [Realtime Subscriptions](#realtime-subscriptions)
7. [Authentication](#authentication)
8. [API Endpoints Summary](#api-endpoints-summary)
9. [Migration Scripts](#migration-scripts)
10. [Performance Optimization](#performance-optimization)

---

## Database Schema

### ERD Diagram

```
┌─────────────────────┐
│       users         │ (Supabase Auth)
│─────────────────────│
│ id (uuid) PK        │◄───────────┐
│ email (text)        │            │
│ created_at          │            │
└─────────────────────┘            │
                                   │
                                   │
┌─────────────────────────────┐   │
│      user_profiles          │   │
│─────────────────────────────│   │
│ id (uuid) PK                │   │
│ user_id (uuid) FK ──────────┼───┘
│ display_name (text)         │
│ avatar_url (text)           │
│ sleep_goal_hours (numeric)  │
│ timezone (text)             │
│ created_at (timestamptz)    │
│ updated_at (timestamptz)    │
└─────────────────────────────┘
         │
         │
         │
    ┌────┴────────────────────────────────────┐
    │                                         │
    │                                         │
    ▼                                         ▼
┌────────────────────────────────┐  ┌──────────────────────────┐
│       sleep_logs               │  │     sleep_goals          │
│────────────────────────────────│  │──────────────────────────│
│ id (uuid) PK                   │  │ id (uuid) PK             │
│ user_id (uuid) FK              │  │ user_id (uuid) FK        │
│ bed_time (timestamptz)         │  │ target_hours (numeric)   │
│ wake_time (timestamptz)        │  │ wake_time (time)         │
│ quality_rating (int)           │  │ bed_time (time)          │
│ notes (text)                   │  │ active_days (int[])      │
│ audio_notes_url (text)         │  │ created_at (timestamptz) │
│ mood_rating (int)              │  │ updated_at (timestamptz) │
│ created_at (timestamptz)       │  └──────────────────────────┘
│ updated_at (timestamptz)       │
│ is_synced (boolean)            │
│ local_updated_at (timestamptz) │
└────────────────────────────────┘
         │
         │
         ▼
┌────────────────────────────────┐
│     sleep_debt_history         │
│────────────────────────────────│
│ id (uuid) PK                   │
│ user_id (uuid) FK              │
│ date (date)                    │
│ debt_hours (numeric)           │
│ baseline_hours (numeric)       │
│ actual_sleep_hours (numeric)   │
│ created_at (timestamptz)       │
└────────────────────────────────┘
         │
         │
         ▼
┌────────────────────────────────┐
│        insights                │
│────────────────────────────────│
│ id (uuid) PK                   │
│ user_id (uuid) FK              │
│ insight_type (text)            │
│ title (text)                   │
│ description (text)             │
│ confidence_score (numeric)     │
│ data_points (jsonb)            │
│ created_at (timestamptz)       │
│ acknowledged_at (timestamptz)  │
└────────────────────────────────┘
```

---

## Database Schema Definitions

### 1. user_profiles

Extended user information beyond Supabase Auth.

```sql
CREATE TABLE user_profiles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  display_name TEXT,
  avatar_url TEXT,
  sleep_goal_hours NUMERIC(4, 2) DEFAULT 8.0 CHECK (sleep_goal_hours >= 4.0 AND sleep_goal_hours <= 12.0),
  timezone TEXT DEFAULT 'UTC',
  onboarding_completed BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  
  UNIQUE(user_id)
);

-- Index for fast user lookups
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);

-- Trigger to auto-update updated_at
CREATE TRIGGER set_updated_at_user_profiles
  BEFORE UPDATE ON user_profiles
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

**Columns:**
- `id`: Primary key
- `user_id`: Foreign key to auth.users (Supabase Auth)
- `display_name`: User's display name (optional)
- `avatar_url`: URL to profile picture in Storage bucket
- `sleep_goal_hours`: User's baseline sleep goal (default 8.0 hours)
- `timezone`: User's timezone for accurate sleep calculations
- `onboarding_completed`: Whether user finished onboarding flow
- `created_at`: Record creation timestamp
- `updated_at`: Record last update timestamp

---

### 2. sleep_logs

Core table storing individual sleep entries.

```sql
CREATE TABLE sleep_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  bed_time TIMESTAMPTZ NOT NULL,
  wake_time TIMESTAMPTZ NOT NULL,
  quality_rating INT CHECK (quality_rating >= 1 AND quality_rating <= 5),
  notes TEXT,
  audio_notes_url TEXT,
  mood_rating INT CHECK (mood_rating >= 1 AND mood_rating <= 5),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  is_synced BOOLEAN DEFAULT false,
  local_updated_at TIMESTAMPTZ,
  
  -- Business constraints
  CONSTRAINT wake_after_bed CHECK (wake_time > bed_time),
  CONSTRAINT reasonable_duration CHECK (
    EXTRACT(EPOCH FROM (wake_time - bed_time)) / 3600 <= 24
  )
);

-- Indexes for common queries
CREATE INDEX idx_sleep_logs_user_id ON sleep_logs(user_id);
CREATE INDEX idx_sleep_logs_created_at ON sleep_logs(created_at DESC);
CREATE INDEX idx_sleep_logs_user_created ON sleep_logs(user_id, created_at DESC);
CREATE INDEX idx_sleep_logs_pending_sync ON sleep_logs(user_id, is_synced) WHERE is_synced = false;

-- Trigger to auto-update updated_at
CREATE TRIGGER set_updated_at_sleep_logs
  BEFORE UPDATE ON sleep_logs
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

**Columns:**
- `id`: Primary key
- `user_id`: Foreign key to auth.users
- `bed_time`: When user went to bed (timestamptz includes timezone)
- `wake_time`: When user woke up
- `quality_rating`: Sleep quality 1-5 (1=poor, 5=excellent)
- `notes`: Optional text notes about the sleep
- `audio_notes_url`: Optional URL to audio notes in Storage bucket
- `mood_rating`: Morning mood 1-5 (1=terrible, 5=energized)
- `created_at`: When log was created
- `updated_at`: When log was last updated
- `is_synced`: Whether this record has been synced to server (for offline-first)
- `local_updated_at`: Client-side timestamp for conflict resolution

**Constraints:**
- `wake_after_bed`: Wake time must be after bed time
- `reasonable_duration`: Sleep duration cannot exceed 24 hours (prevent data entry errors)

---

### 3. sleep_goals

User's sleep goals and preferences.

```sql
CREATE TABLE sleep_goals (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  target_hours NUMERIC(4, 2) NOT NULL DEFAULT 8.0 CHECK (target_hours >= 4.0 AND target_hours <= 12.0),
  wake_time TIME,
  bed_time TIME,
  active_days INT[] DEFAULT ARRAY[1,2,3,4,5,6,7], -- 1=Mon, 7=Sun
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  
  UNIQUE(user_id)
);

-- Index
CREATE INDEX idx_sleep_goals_user_id ON sleep_goals(user_id);

-- Trigger
CREATE TRIGGER set_updated_at_sleep_goals
  BEFORE UPDATE ON sleep_goals
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

**Columns:**
- `id`: Primary key
- `user_id`: Foreign key to auth.users
- `target_hours`: Target sleep hours per night (e.g., 8.0)
- `wake_time`: Desired wake time (time without date)
- `bed_time`: Desired bed time
- `active_days`: Array of active days (1-7, where 1=Monday)
- `created_at`: Record creation timestamp
- `updated_at`: Record last update timestamp

---

### 4. sleep_debt_history

Historical sleep debt calculations (pre-calculated for performance).

```sql
CREATE TABLE sleep_debt_history (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  debt_hours NUMERIC(5, 2) NOT NULL DEFAULT 0.0,
  baseline_hours NUMERIC(4, 2) NOT NULL DEFAULT 8.0,
  actual_sleep_hours NUMERIC(5, 2) NOT NULL DEFAULT 0.0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  
  UNIQUE(user_id, date)
);

-- Indexes
CREATE INDEX idx_sleep_debt_history_user_date ON sleep_debt_history(user_id, date DESC);

COMMENT ON TABLE sleep_debt_history IS 'Pre-calculated daily sleep debt for fast dashboard queries';
```

**Columns:**
- `id`: Primary key
- `user_id`: Foreign key to auth.users
- `date`: The date for this debt calculation
- `debt_hours`: Calculated sleep debt (positive = owed sleep, negative = extra sleep)
- `baseline_hours`: User's sleep goal for that day
- `actual_sleep_hours`: Actual hours slept
- `created_at`: When calculation was performed

**Purpose:** Pre-calculate and cache sleep debt to avoid expensive aggregations on dashboard load.

---

### 5. insights

AI-generated insights and recommendations.

```sql
CREATE TABLE insights (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  insight_type TEXT NOT NULL CHECK (insight_type IN (
    'pattern_detected',
    'goal_achievement',
    'recommendation',
    'warning',
    'celebration'
  )),
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  confidence_score NUMERIC(3, 2) CHECK (confidence_score >= 0.0 AND confidence_score <= 1.0),
  data_points JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  acknowledged_at TIMESTAMPTZ,
  
  -- Only show unacknowledged insights by default
  CONSTRAINT valid_data_points CHECK (jsonb_typeof(data_points) = 'object')
);

-- Indexes
CREATE INDEX idx_insights_user_id ON insights(user_id);
CREATE INDEX idx_insights_unacknowledged ON insights(user_id, acknowledged_at) WHERE acknowledged_at IS NULL;
CREATE INDEX idx_insights_created_at ON insights(created_at DESC);

COMMENT ON TABLE insights IS 'AI-generated insights from sleep patterns';
COMMENT ON COLUMN insights.confidence_score IS 'Confidence level 0.0-1.0 for this insight';
COMMENT ON COLUMN insights.data_points IS 'Supporting data in JSON format';
```

**Columns:**
- `id`: Primary key
- `user_id`: Foreign key to auth.users
- `insight_type`: Type of insight (pattern_detected, goal_achievement, etc.)
- `title`: Short insight title (e.g., "You're sleeping better on weekdays")
- `description`: Detailed explanation
- `confidence_score`: AI confidence 0.0-1.0
- `data_points`: Supporting data in JSON (chart data, statistics)
- `created_at`: When insight was generated
- `acknowledged_at`: When user dismissed/acknowledged the insight

**Example data_points JSON:**
```json
{
  "average_quality": 4.2,
  "trend": "improving",
  "sample_size": 14,
  "comparison": {
    "weekday_avg": 7.8,
    "weekend_avg": 6.5
  }
}
```

---

## Row-Level Security (RLS) Policies

### Enable RLS on All Tables

```sql
-- Enable RLS
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE sleep_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE sleep_goals ENABLE ROW LEVEL SECURITY;
ALTER TABLE sleep_debt_history ENABLE ROW LEVEL SECURITY;
ALTER TABLE insights ENABLE ROW LEVEL SECURITY;
```

### 1. user_profiles Policies

```sql
-- Users can view their own profile
CREATE POLICY "Users can view own profile"
  ON user_profiles
  FOR SELECT
  USING (auth.uid() = user_id);

-- Users can insert their own profile (once)
CREATE POLICY "Users can insert own profile"
  ON user_profiles
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Users can update their own profile
CREATE POLICY "Users can update own profile"
  ON user_profiles
  FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Users cannot delete their profile (use cascade from auth.users)
-- No DELETE policy = no one can delete
```

### 2. sleep_logs Policies

```sql
-- Users can view their own sleep logs
CREATE POLICY "Users can view own sleep logs"
  ON sleep_logs
  FOR SELECT
  USING (auth.uid() = user_id);

-- Users can insert their own sleep logs
CREATE POLICY "Users can insert own sleep logs"
  ON sleep_logs
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Users can update their own sleep logs
CREATE POLICY "Users can update own sleep logs"
  ON sleep_logs
  FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Users can delete their own sleep logs
CREATE POLICY "Users can delete own sleep logs"
  ON sleep_logs
  FOR DELETE
  USING (auth.uid() = user_id);
```

### 3. sleep_goals Policies

```sql
-- Users can view their own goals
CREATE POLICY "Users can view own goals"
  ON sleep_goals
  FOR SELECT
  USING (auth.uid() = user_id);

-- Users can insert their own goals
CREATE POLICY "Users can insert own goals"
  ON sleep_goals
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Users can update their own goals
CREATE POLICY "Users can update own goals"
  ON sleep_goals
  FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);
```

### 4. sleep_debt_history Policies

```sql
-- Users can view their own debt history
CREATE POLICY "Users can view own debt history"
  ON sleep_debt_history
  FOR SELECT
  USING (auth.uid() = user_id);

-- Only system can insert debt history (via Edge Functions with service_role)
-- No INSERT policy = users cannot insert directly

-- Only system can update debt history
-- No UPDATE policy = users cannot update directly
```

### 5. insights Policies

```sql
-- Users can view their own insights
CREATE POLICY "Users can view own insights"
  ON insights
  FOR SELECT
  USING (auth.uid() = user_id);

-- Users can acknowledge insights (update acknowledged_at only)
CREATE POLICY "Users can acknowledge own insights"
  ON insights
  FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (
    auth.uid() = user_id AND
    acknowledged_at IS NOT NULL
  );

-- Only system can insert insights
-- No INSERT policy = users cannot insert directly
```

---

## Database Functions & Triggers

### 1. update_updated_at_column()

Automatically update `updated_at` on row changes.

```sql
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

### 2. calculate_sleep_duration()

Calculate sleep duration in hours from bed_time and wake_time.

```sql
CREATE OR REPLACE FUNCTION calculate_sleep_duration(
  p_bed_time TIMESTAMPTZ,
  p_wake_time TIMESTAMPTZ
)
RETURNS NUMERIC AS $$
BEGIN
  RETURN EXTRACT(EPOCH FROM (p_wake_time - p_bed_time)) / 3600.0;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Usage example:
-- SELECT calculate_sleep_duration('2026-02-27 22:00:00+00', '2026-02-28 06:30:00+00');
-- Returns: 8.5
```

### 3. get_sleep_debt()

Calculate cumulative sleep debt for a user.

```sql
CREATE OR REPLACE FUNCTION get_sleep_debt(
  p_user_id UUID,
  p_days INT DEFAULT 30
)
RETURNS TABLE(
  total_debt_hours NUMERIC,
  average_debt_per_night NUMERIC,
  nights_analyzed INT
) AS $$
BEGIN
  RETURN QUERY
  SELECT
    SUM(
      COALESCE(
        (
          SELECT sleep_goal_hours
          FROM user_profiles
          WHERE user_id = p_user_id
        ),
        8.0
      ) - calculate_sleep_duration(bed_time, wake_time)
    ) AS total_debt_hours,
    AVG(
      COALESCE(
        (
          SELECT sleep_goal_hours
          FROM user_profiles
          WHERE user_id = p_user_id
        ),
        8.0
      ) - calculate_sleep_duration(bed_time, wake_time)
    ) AS average_debt_per_night,
    COUNT(*)::INT AS nights_analyzed
  FROM sleep_logs
  WHERE
    user_id = p_user_id AND
    created_at >= NOW() - INTERVAL '1 day' * p_days;
END;
$$ LANGUAGE plpgsql STABLE;

-- Usage:
-- SELECT * FROM get_sleep_debt('user-uuid-here', 30);
```

### 4. get_weekly_stats()

Get weekly sleep statistics.

```sql
CREATE OR REPLACE FUNCTION get_weekly_stats(
  p_user_id UUID,
  p_week_offset INT DEFAULT 0
)
RETURNS TABLE(
  week_start DATE,
  week_end DATE,
  total_nights INT,
  average_hours NUMERIC,
  average_quality NUMERIC,
  total_debt_hours NUMERIC
) AS $$
DECLARE
  v_week_start DATE;
  v_week_end DATE;
  v_baseline NUMERIC;
BEGIN
  -- Calculate week boundaries
  v_week_start := DATE_TRUNC('week', CURRENT_DATE) + INTERVAL '1 week' * p_week_offset;
  v_week_end := v_week_start + INTERVAL '6 days';
  
  -- Get user's baseline
  SELECT sleep_goal_hours INTO v_baseline
  FROM user_profiles
  WHERE user_id = p_user_id;
  
  v_baseline := COALESCE(v_baseline, 8.0);
  
  RETURN QUERY
  SELECT
    v_week_start AS week_start,
    v_week_end AS week_end,
    COUNT(*)::INT AS total_nights,
    AVG(calculate_sleep_duration(bed_time, wake_time)) AS average_hours,
    AVG(quality_rating) AS average_quality,
    SUM(v_baseline - calculate_sleep_duration(bed_time, wake_time)) AS total_debt_hours
  FROM sleep_logs
  WHERE
    user_id = p_user_id AND
    created_at::DATE BETWEEN v_week_start AND v_week_end;
END;
$$ LANGUAGE plpgsql STABLE;

-- Usage:
-- SELECT * FROM get_weekly_stats('user-uuid-here', 0); -- Current week
-- SELECT * FROM get_weekly_stats('user-uuid-here', -1); -- Last week
```

### 5. Trigger: auto_create_user_profile

Automatically create profile when user signs up.

```sql
CREATE OR REPLACE FUNCTION auto_create_user_profile()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO user_profiles (user_id, display_name, timezone)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'display_name', split_part(NEW.email, '@', 1)),
    COALESCE(NEW.raw_user_meta_data->>'timezone', 'UTC')
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Attach trigger to auth.users
CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION auto_create_user_profile();
```

### 6. Trigger: update_sleep_debt_history

Update sleep debt history when new sleep log is added.

```sql
CREATE OR REPLACE FUNCTION update_sleep_debt_history()
RETURNS TRIGGER AS $$
DECLARE
  v_baseline NUMERIC;
  v_duration NUMERIC;
  v_debt NUMERIC;
  v_log_date DATE;
BEGIN
  -- Get user's baseline
  SELECT sleep_goal_hours INTO v_baseline
  FROM user_profiles
  WHERE user_id = NEW.user_id;
  
  v_baseline := COALESCE(v_baseline, 8.0);
  
  -- Calculate duration
  v_duration := calculate_sleep_duration(NEW.bed_time, NEW.wake_time);
  
  -- Calculate debt (positive = sleep owed, negative = extra sleep)
  v_debt := v_baseline - v_duration;
  
  -- Use wake_time date as the log date
  v_log_date := NEW.wake_time::DATE;
  
  -- Upsert debt history
  INSERT INTO sleep_debt_history (
    user_id,
    date,
    debt_hours,
    baseline_hours,
    actual_sleep_hours
  )
  VALUES (
    NEW.user_id,
    v_log_date,
    v_debt,
    v_baseline,
    v_duration
  )
  ON CONFLICT (user_id, date)
  DO UPDATE SET
    debt_hours = EXCLUDED.debt_hours,
    baseline_hours = EXCLUDED.baseline_hours,
    actual_sleep_hours = EXCLUDED.actual_sleep_hours;
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Attach trigger
CREATE TRIGGER on_sleep_log_inserted
  AFTER INSERT ON sleep_logs
  FOR EACH ROW
  EXECUTE FUNCTION update_sleep_debt_history();

CREATE TRIGGER on_sleep_log_updated
  AFTER UPDATE ON sleep_logs
  FOR EACH ROW
  WHEN (OLD.bed_time IS DISTINCT FROM NEW.bed_time OR OLD.wake_time IS DISTINCT FROM NEW.wake_time)
  EXECUTE FUNCTION update_sleep_debt_history();
```

---

## Edge Functions (Deno)

### 1. calculate-insights

Generates AI insights based on sleep patterns.

**File:** `supabase/functions/calculate-insights/index.ts`

```typescript
import { serve } from 'https://deno.land/std@0.168.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

interface SleepLog {
  bed_time: string
  wake_time: string
  quality_rating: number
}

interface Insight {
  type: string
  title: string
  description: string
  confidence: number
  data: any
}

serve(async (req) => {
  try {
    const { userId } = await req.json()
    
    // Create Supabase client with user's auth
    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_ANON_KEY') ?? '',
      {
        global: {
          headers: { Authorization: req.headers.get('Authorization')! },
        },
      }
    )
    
    // Fetch last 30 days of sleep logs
    const { data: logs, error } = await supabaseClient
      .from('sleep_logs')
      .select('bed_time, wake_time, quality_rating, created_at')
      .eq('user_id', userId)
      .gte('created_at', new Date(Date.now() - 30 * 24 * 60 * 60 * 1000).toISOString())
      .order('created_at', { ascending: true })
    
    if (error) throw error
    
    // Generate insights
    const insights: Insight[] = []
    
    // Insight 1: Sleep quality trend
    if (logs.length >= 7) {
      const recentQuality = logs.slice(-7).reduce((acc, log) => acc + log.quality_rating, 0) / 7
      const olderQuality = logs.slice(0, 7).reduce((acc, log) => acc + log.quality_rating, 0) / 7
      
      if (recentQuality > olderQuality + 0.5) {
        insights.push({
          type: 'pattern_detected',
          title: 'Your sleep quality is improving! 📈',
          description: `Your average sleep quality increased from ${olderQuality.toFixed(1)} to ${recentQuality.toFixed(1)} over the past week.`,
          confidence: 0.85,
          data: { trend: 'improving', recent: recentQuality, older: olderQuality }
        })
      }
    }
    
    // Insight 2: Consistency detection
    const durations = logs.map(log => {
      const duration = (new Date(log.wake_time).getTime() - new Date(log.bed_time).getTime()) / (1000 * 60 * 60)
      return duration
    })
    
    if (durations.length >= 14) {
      const avgDuration = durations.reduce((a, b) => a + b, 0) / durations.length
      const variance = durations.reduce((sum, d) => sum + Math.pow(d - avgDuration, 2), 0) / durations.length
      const stdDev = Math.sqrt(variance)
      
      if (stdDev < 0.5) {
        insights.push({
          type: 'celebration',
          title: 'Great consistency! ⭐',
          description: `You've maintained a consistent sleep schedule with an average of ${avgDuration.toFixed(1)} hours per night.`,
          confidence: 0.92,
          data: { average: avgDuration, consistency: 1 - stdDev }
        })
      }
    }
    
    // Insight 3: Goal achievement
    const { data: profile } = await supabaseClient
      .from('user_profiles')
      .select('sleep_goal_hours')
      .eq('user_id', userId)
      .single()
    
    if (profile && durations.length >= 7) {
      const recentAvg = durations.slice(-7).reduce((a, b) => a + b, 0) / 7
      const goalDiff = recentAvg - profile.sleep_goal_hours
      
      if (Math.abs(goalDiff) < 0.3) {
        insights.push({
          type: 'goal_achievement',
          title: 'You hit your sleep goal! 🎯',
          description: `You averaged ${recentAvg.toFixed(1)} hours this week, right on your ${profile.sleep_goal_hours} hour goal.`,
          confidence: 0.95,
          data: { actual: recentAvg, goal: profile.sleep_goal_hours }
        })
      } else if (goalDiff < -1.0) {
        insights.push({
          type: 'warning',
          title: 'You might be under-sleeping ⚠️',
          description: `You averaged ${recentAvg.toFixed(1)} hours this week, ${Math.abs(goalDiff).toFixed(1)} hours below your goal.`,
          confidence: 0.88,
          data: { actual: recentAvg, goal: profile.sleep_goal_hours, deficit: Math.abs(goalDiff) }
        })
      }
    }
    
    // Save insights to database
    for (const insight of insights) {
      await supabaseClient
        .from('insights')
        .insert({
          user_id: userId,
          insight_type: insight.type,
          title: insight.title,
          description: insight.description,
          confidence_score: insight.confidence,
          data_points: insight.data,
        })
    }
    
    return new Response(
      JSON.stringify({ insights, count: insights.length }),
      { headers: { 'Content-Type': 'application/json' } }
    )
    
  } catch (error) {
    return new Response(
      JSON.stringify({ error: error.message }),
      { status: 400, headers: { 'Content-Type': 'application/json' } }
    )
  }
})
```

**Invocation:**
```bash
curl -X POST 'https://PROJECT_REF.supabase.co/functions/v1/calculate-insights' \
  -H "Authorization: Bearer USER_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"userId": "user-uuid-here"}'
```

### 2. generate-sleep-score

Calculate a composite sleep score (0-100).

**File:** `supabase/functions/generate-sleep-score/index.ts`

```typescript
import { serve } from 'https://deno.land/std@0.168.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

serve(async (req) => {
  try {
    const { userId, days = 7 } = await req.json()
    
    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_ANON_KEY') ?? '',
      { global: { headers: { Authorization: req.headers.get('Authorization')! } } }
    )
    
    // Fetch recent logs
    const { data: logs, error } = await supabaseClient
      .from('sleep_logs')
      .select('bed_time, wake_time, quality_rating')
      .eq('user_id', userId)
      .gte('created_at', new Date(Date.now() - days * 24 * 60 * 60 * 1000).toISOString())
    
    if (error) throw error
    if (logs.length === 0) {
      return new Response(
        JSON.stringify({ score: 0, message: 'No sleep data available' }),
        { headers: { 'Content-Type': 'application/json' } }
      )
    }
    
    // Get user's goal
    const { data: profile } = await supabaseClient
      .from('user_profiles')
      .select('sleep_goal_hours')
      .eq('user_id', userId)
      .single()
    
    const goalHours = profile?.sleep_goal_hours ?? 8.0
    
    // Calculate score components (each 0-100)
    let durationScore = 0
    let qualityScore = 0
    let consistencyScore = 0
    
    // 1. Duration Score (40% weight)
    const durations = logs.map(log => 
      (new Date(log.wake_time).getTime() - new Date(log.bed_time).getTime()) / (1000 * 60 * 60)
    )
    const avgDuration = durations.reduce((a, b) => a + b, 0) / durations.length
    const durationDiff = Math.abs(avgDuration - goalHours)
    durationScore = Math.max(0, 100 - (durationDiff * 20)) // Lose 20 points per hour difference
    
    // 2. Quality Score (40% weight)
    const avgQuality = logs.reduce((sum, log) => sum + log.quality_rating, 0) / logs.length
    qualityScore = (avgQuality / 5.0) * 100
    
    // 3. Consistency Score (20% weight)
    const variance = durations.reduce((sum, d) => sum + Math.pow(d - avgDuration, 2), 0) / durations.length
    const stdDev = Math.sqrt(variance)
    consistencyScore = Math.max(0, 100 - (stdDev * 40)) // Lose 40 points per hour std dev
    
    // Calculate weighted final score
    const finalScore = Math.round(
      (durationScore * 0.4) + (qualityScore * 0.4) + (consistencyScore * 0.2)
    )
    
    return new Response(
      JSON.stringify({
        score: finalScore,
        components: {
          duration: Math.round(durationScore),
          quality: Math.round(qualityScore),
          consistency: Math.round(consistencyScore),
        },
        metrics: {
          average_hours: parseFloat(avgDuration.toFixed(2)),
          average_quality: parseFloat(avgQuality.toFixed(2)),
          consistency: parseFloat((1 - (stdDev / avgDuration)).toFixed(2)),
        },
      }),
      { headers: { 'Content-Type': 'application/json' } }
    )
    
  } catch (error) {
    return new Response(
      JSON.stringify({ error: error.message }),
      { status: 400, headers: { 'Content-Type': 'application/json' } }
    )
  }
})
```

---

## Storage Buckets

### 1. avatars (Public)

Store user profile pictures.

```sql
-- Create bucket
INSERT INTO storage.buckets (id, name, public)
VALUES ('avatars', 'avatars', true);

-- Policy: Users can upload their own avatar
CREATE POLICY "Users can upload own avatar"
  ON storage.objects
  FOR INSERT
  WITH CHECK (
    bucket_id = 'avatars' AND
    auth.uid()::text = (storage.foldername(name))[1]
  );

-- Policy: Anyone can view avatars
CREATE POLICY "Avatars are publicly accessible"
  ON storage.objects
  FOR SELECT
  USING (bucket_id = 'avatars');

-- Policy: Users can update their own avatar
CREATE POLICY "Users can update own avatar"
  ON storage.objects
  FOR UPDATE
  USING (
    bucket_id = 'avatars' AND
    auth.uid()::text = (storage.foldername(name))[1]
  );

-- Policy: Users can delete their own avatar
CREATE POLICY "Users can delete own avatar"
  ON storage.objects
  FOR DELETE
  USING (
    bucket_id = 'avatars' AND
    auth.uid()::text = (storage.foldername(name))[1]
  );
```

**Folder Structure:** `avatars/{user_id}/avatar.jpg`

### 2. audio_notes (Private)

Store voice notes for sleep logs.

```sql
-- Create bucket
INSERT INTO storage.buckets (id, name, public)
VALUES ('audio_notes', 'audio_notes', false);

-- Policy: Users can upload their own audio notes
CREATE POLICY "Users can upload own audio notes"
  ON storage.objects
  FOR INSERT
  WITH CHECK (
    bucket_id = 'audio_notes' AND
    auth.uid()::text = (storage.foldername(name))[1]
  );

-- Policy: Users can view their own audio notes
CREATE POLICY "Users can view own audio notes"
  ON storage.objects
  FOR SELECT
  USING (
    bucket_id = 'audio_notes' AND
    auth.uid()::text = (storage.foldername(name))[1]
  );

-- Policy: Users can delete their own audio notes
CREATE POLICY "Users can delete own audio notes"
  ON storage.objects
  FOR DELETE
  USING (
    bucket_id = 'audio_notes' AND
    auth.uid()::text = (storage.foldername(name))[1]
  );
```

**Folder Structure:** `audio_notes/{user_id}/{log_id}.m4a`

---

## Realtime Subscriptions

### Client-Side Realtime Setup

```dart
// lib/core/data/datasources/sleep_log_remote_datasource.dart
import 'package:supabase_flutter/supabase_flutter.dart';

class SleepLogRemoteDataSourceImpl implements SleepLogRemoteDataSource {
  final SupabaseClient supabase;
  
  SleepLogRemoteDataSourceImpl(this.supabase);
  
  @override
  Stream<List<SleepLog>> watchSleepLogs(String userId) {
    // Subscribe to real-time changes
    return supabase
      .from('sleep_logs')
      .stream(primaryKey: ['id'])
      .eq('user_id', userId)
      .order('created_at', ascending: false)
      .map((data) => data.map((json) => SleepLogDTO.fromJson(json).toEntity()).toList());
  }
  
  @override
  Stream<SleepDebt> watchSleepDebt(String userId) {
    // Subscribe to debt history changes
    return supabase
      .from('sleep_debt_history')
      .stream(primaryKey: ['id'])
      .eq('user_id', userId)
      .order('date', ascending: false)
      .limit(30)
      .map((data) {
        final totalDebt = data.fold<double>(0.0, (sum, item) => sum + (item['debt_hours'] as num).toDouble());
        return SleepDebt(
          totalHours: totalDebt,
          days: data.length,
          averagePerNight: data.isEmpty ? 0.0 : totalDebt / data.length,
        );
      });
  }
}
```

### Realtime Channels Configuration

```sql
-- Enable realtime for tables
ALTER PUBLICATION supabase_realtime ADD TABLE sleep_logs;
ALTER PUBLICATION supabase_realtime ADD TABLE sleep_debt_history;
ALTER PUBLICATION supabase_realtime ADD TABLE insights;
```

**Benefits:**
- ✅ Instant UI updates when data changes
- ✅ Multi-device synchronization
- ✅ No polling required
- ✅ Collaborative features (future: shared sleep tracking for couples)

---

## Authentication

### Email + Password Authentication

```dart
// lib/core/data/datasources/auth_remote_datasource.dart
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabase;
  
  AuthRemoteDataSourceImpl(this.supabase);
  
  @override
  Future<User> signUp(String email, String password, String displayName) async {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
      data: {
        'display_name': displayName,
      },
    );
    
    if (response.user == null) {
      throw AuthException('Sign up failed');
    }
    
    return UserMapper.fromAuth(response.user!);
  }
  
  @override
  Future<User> signIn(String email, String password) async {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
    
    if (response.user == null) {
      throw AuthException('Sign in failed');
    }
    
    return UserMapper.fromAuth(response.user!);
  }
  
  @override
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }
  
  @override
  Future<User?> getCurrentUser() async {
    final session = supabase.auth.currentSession;
    return session?.user != null ? UserMapper.fromAuth(session!.user) : null;
  }
  
  @override
  Stream<AuthState> watchAuthState() {
    return supabase.auth.onAuthStateChange.map((event) {
      return AuthState(
        user: event.session?.user != null ? UserMapper.fromAuth(event.session!.user) : null,
        event: event.event,
      );
    });
  }
}
```

### OAuth Providers (Phase 2)

```dart
// Google Sign-In
Future<void> signInWithGoogle() async {
  await supabase.auth.signInWithOAuth(
    Provider.google,
    redirectTo: 'riseapp://login-callback',
  );
}

// Apple Sign-In
Future<void> signInWithApple() async {
  await supabase.auth.signInWithOAuth(
    Provider.apple,
    redirectTo: 'riseapp://login-callback',
  );
}
```

---

## API Endpoints Summary

### PostgREST Auto-Generated Endpoints

All tables automatically get REST endpoints via Supabase PostgREST:

| HTTP Method | Endpoint | Description |
|-------------|----------|-------------|
| `GET` | `/rest/v1/sleep_logs` | List sleep logs (filtered by RLS) |
| `POST` | `/rest/v1/sleep_logs` | Create new sleep log |
| `PATCH` | `/rest/v1/sleep_logs?id=eq.{id}` | Update sleep log |
| `DELETE` | `/rest/v1/sleep_logs?id=eq.{id}` | Delete sleep log |
| `GET` | `/rest/v1/user_profiles` | Get user profile |
| `PATCH` | `/rest/v1/user_profiles?user_id=eq.{id}` | Update profile |

**Query Parameters:**
- `select`: Choose columns (e.g., `?select=id,bed_time,wake_time`)
- `filter`: Filter rows (e.g., `?quality_rating=gte.4`)
- `order`: Sort results (e.g., `?order=created_at.desc`)
- `limit`: Limit results (e.g., `?limit=20`)
- `offset`: Pagination (e.g., `?offset=20`)

### RPC Function Endpoints

| HTTP Method | Endpoint | Description |
|-------------|----------|-------------|
| `POST` | `/rest/v1/rpc/get_sleep_debt` | Calculate sleep debt |
| `POST` | `/rest/v1/rpc/get_weekly_stats` | Get weekly statistics |
| `POST` | `/rest/v1/rpc/calculate_sleep_duration` | Calculate duration |

**Example RPC Call:**
```bash
curl -X POST 'https://PROJECT_REF.supabase.co/rest/v1/rpc/get_sleep_debt' \
  -H "apikey: YOUR_ANON_KEY" \
  -H "Authorization: Bearer USER_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"p_user_id": "user-uuid-here", "p_days": 30}'
```

### Edge Functions Endpoints

| HTTP Method | Endpoint | Description |
|-------------|----------|-------------|
| `POST` | `/functions/v1/calculate-insights` | Generate AI insights |
| `POST` | `/functions/v1/generate-sleep-score` | Calculate sleep score |

---

## Migration Scripts

### Initial Migration (001_initial_schema.sql)

```sql
-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create update_updated_at function
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create user_profiles table
CREATE TABLE user_profiles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  display_name TEXT,
  avatar_url TEXT,
  sleep_goal_hours NUMERIC(4, 2) DEFAULT 8.0 CHECK (sleep_goal_hours >= 4.0 AND sleep_goal_hours <= 12.0),
  timezone TEXT DEFAULT 'UTC',
  onboarding_completed BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id)
);

CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);

CREATE TRIGGER set_updated_at_user_profilesres
  BEFORE UPDATE ON user_profiles
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- Create sleep_logs table
CREATE TABLE sleep_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  bed_time TIMESTAMPTZ NOT NULL,
  wake_time TIMESTAMPTZ NOT NULL,
  quality_rating INT CHECK (quality_rating >= 1 AND quality_rating <= 5),
  notes TEXT,
  audio_notes_url TEXT,
  mood_rating INT CHECK (mood_rating >= 1 AND mood_rating <= 5),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  is_synced BOOLEAN DEFAULT false,
  local_updated_at TIMESTAMPTZ,
  CONSTRAINT wake_after_bed CHECK (wake_time > bed_time),
  CONSTRAINT reasonable_duration CHECK (
    EXTRACT(EPOCH FROM (wake_time - bed_time)) / 3600 <= 24
  )
);

CREATE INDEX idx_sleep_logs_user_id ON sleep_logs(user_id);
CREATE INDEX idx_sleep_logs_created_at ON sleep_logs(created_at DESC);
CREATE INDEX idx_sleep_logs_user_created ON sleep_logs(user_id, created_at DESC);
CREATE INDEX idx_sleep_logs_pending_sync ON sleep_logs(user_id, is_synced) WHERE is_synced = false;

CREATE TRIGGER set_updated_at_sleep_logs
  BEFORE UPDATE ON sleep_logs
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- ... (Continue with other tables)

-- Enable RLS
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE sleep_logs ENABLE ROW LEVEL SECURITY;

-- Create RLS policies
CREATE POLICY "Users can view own profile"
  ON user_profiles FOR SELECT
  USING (auth.uid() = user_id);

-- ... (Continue with other policies)
```

### Run Migration

```bash
# Using Supabase CLI
supabase db push

# Or manually in Supabase Dashboard SQL Editor
```

---

## Performance Optimization

### 1. Indexing Strategy

```sql
-- Composite index for common dashboard query
CREATE INDEX idx_sleep_logs_user_created_quality
  ON sleep_logs(user_id, created_at DESC, quality_rating);

-- Partial index for pending sync (smaller, faster)
CREATE INDEX idx_sleep_logs_pending_sync
  ON sleep_logs(user_id, is_synced)
  WHERE is_synced = false;

-- Index for date-range queries
CREATE INDEX idx_sleep_debt_history_user_date
  ON sleep_debt_history(user_id, date DESC);
```

### 2. Query Optimization

```sql
-- ❌ BAD: N+1 query problem
-- Client makes multiple queries in a loop

-- ✅ GOOD: Single query with JOIN
SELECT
  sl.*,
  up.sleep_goal_hours
FROM sleep_logs sl
JOIN user_profiles up ON up.user_id = sl.user_id
WHERE sl.user_id = 'user-uuid-here'
ORDER BY sl.created_at DESC
LIMIT 20;
```

### 3. Connection Pooling

Supabase uses PgBouncer for connection pooling by default.

**Direct Connection (for migrations):**
```
postgres://[user]:[password]@db.[project_ref].supabase.co:5432/postgres
```

**Pooled Connection (for app):**
```
postgres://[user]:[password]@db.[project_ref].supabase.co:6543/postgres
```

### 4. Caching Strategy

- **Client-side:** SQLite cache for 24 hours
- **CDN caching:** Avatar images cached for 7 days
- **Pre-calculated aggregates:** sleep_debt_history table
- **Realtime subscriptions:** Avoid polling, use push updates

---

## Next Steps

1. **Create Supabase Project**
   ```bash
   # Install Supabase CLI
   npm install -g supabase
   
   # Login
   supabase login
   
   # Init project
   supabase init
   
   # Start local dev
   supabase start
   ```

2. **Run Migrations**
   - Copy migration SQL to `supabase/migrations/`
   - Run `supabase db push`

3. **Deploy Edge Functions**
   ```bash
   supabase functions deploy calculate-insights
   supabase functions deploy generate-sleep-score
   ```

4. **Configure Storage Buckets**
   - Create buckets in Supabase Dashboard
   - Apply RLS policies

5. **Test Realtime**
   - Enable realtime in Dashboard
   - Test subscriptions from Flutter app

---

## Changelog

### Version 1.0 - February 27, 2026
- Initial API design document
- Complete database schema with 5 core tables
- Row-Level Security policies for all tables
- 6 database functions for calculations
- 3 automated triggers
- 2 Edge Functions (insights, sleep score)
- 2 Storage buckets (avatars, audio notes)
- Realtime subscription configurations
- Authentication flows
- Migration scripts
- Performance indexes

---

## References

- [Supabase Documentation](https://supabase.com/docs)
- [PostgREST API Reference](https://postgrest.org/en/stable/)
- [PostgreSQL Functions](https://www.postgresql.org/docs/current/functions.html)
- [Row-Level Security](https://supabase.com/docs/guides/auth/row-level-security)
- [TECHNICAL_ARCHITECTURE.md](./TECHNICAL_ARCHITECTURE.md) - System architecture
- [UI_UX_DESIGN.md](./UI_UX_DESIGN.md) - Design system
- [ROADMAP.md](./ROADMAP.md) - Development timeline
