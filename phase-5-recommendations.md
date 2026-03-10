# Phase 5: Recommendations & Smart Features

## Goal
Implement personalized sleep recommendations, habit suggestions, and smart alarms using 90-minute sleep cycle detection.

## Tasks

- [ ] **Create recommendation engine**  
  Create `lib/features/recommendations/domain/usecases/recommendation_engine.dart`  
  Method calculateOptimalSleepWindow() returns bedtime 8h before wake, adjusted for melatonin window (9-11 PM)  
  → Verify: User wake time 7am, sleep need 8h → recommends 10:30 PM bedtime

- [ ] **Build habit suggestion system**  
  Analyze recent logs for patterns (low quality, inconsistent schedule)  
  Generate 3-5 HabitRecommendations (wind-down routine, consistent schedule, screen time reduction)  
  → Verify: 3 low-quality logs in a row triggers "Start a wind-down routine 1h before bed"

- [ ] **Implement smart alarm**  
  Create `lib/features/smart_alarm/domain/usecases/smart_alarm.dart`  
  Method calculateOptimalWakeTime() finds 90-min cycle boundary within wake window  
  → Verify: Target 7:00am with 30-min window → alarm set for 6:45am (cycle boundary)

- [ ] **Setup notification scheduler**  
  Create `lib/services/notifications/notification_service.dart`  
  Schedule bedtime reminder (default 21:00), wind-down (1h before bed), smart alarm  
  → Verify: 21:00 local notification fires: "Bedtime in 30 minutes"

- [ ] **Add wind-down notifications**  
  1 hour before calculated bedtime, send notification  
  → Verify: Bedtime 10:30 PM → 9:30 PM notification "Start relaxing in 1 hour"

- [ ] **Build recommendations screen**  
  Create `lib/features/recommendations/presentation/recommendations_screen.dart`  
  List of active recommendations with "Done" and "Dismiss" actions  
  Track which recommendations were followed  
  → Verify: Can mark recommendation as done, data persists

## Done When

- [ ] Optimal sleep window displays on home screen (bedtime + wake time)
- [ ] Habit recommendations generate weekly based on sleep log patterns
- [ ] Smart alarm calculates wake time within user's window at 90-min cycle boundary
- [ ] Bedtime notifications fire daily at user-configured time (default 21:00)
- [ ] Wind-down reminders send 1 hour before bedtime
- [ ] Can view, track, and mark recommendations as done or dismissed

## Notes

**Timeline:** Weeks 17-20 (July 2026)  
**Algorithm Reference:** ROADMAP lines 500-600 (RecommendationEngine and SmartAlarm examples)  
**Notifications:** Local notifications (flutter_local_notifications), not push  
**Smart Alarm Logic:** 90-minute cycles starting from bedtime, wake within window (e.g., 6:30-7:00am)  
**Testing:** Unit tests for calculateOptimalSleepWindow(), calculateOptimalWakeTime(); integration test for notification scheduling  
**Dependencies:** flutter_local_notifications (16.0.0)
