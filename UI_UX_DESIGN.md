# UI/UX Design System
**Rise Sleep Tracker Clone - Design Specifications**

**Version:** 1.0  
**Last Updated:** January 2025  
**Status:** Design Phase  
**Platform:** Flutter (iOS + Android)

---

## Table of Contents
1. [Design Philosophy](#design-philosophy)
2. [Design System Selection](#design-system-selection)
3. [Color System](#color-system)
4. [Typography](#typography)
5. [Component Library](#component-library)
6. [Screen Layouts](#screen-layouts)
7. [Animation & Interactions](#animation--interactions)
8. [Accessibility](#accessibility)
9. [Stitch Prompts (Rapid Prototyping)](#stitch-prompts-rapid-prototyping)
10. [Flutter Implementation](#flutter-implementation)

---

## Design Philosophy

### Core Principles
1. **Calm & Restful** - Design should evoke relaxation, not stimulation
2. **Readable & Clear** - Information hierarchy that reduces cognitive load
3. **Accessible First** - WCAG 2.1 AA minimum (AAA target for text)
4. **Dark Mode Native** - Both themes are first-class, not afterthoughts
5. **Consistent & Predictable** - Familiar patterns reduce learning curve

### Emotional Goals
- **Trust** - Professional, backed by science
- **Calm** - Soft colors, gentle transitions, breathing room
- **Progress** - Visible improvement over time
- **Control** - User owns their data and experience

### Anti-Patterns to Avoid
- ❌ Vibrant, energetic colors (too stimulating for sleep context)
- ❌ Excessive animations (can cause motion sickness, drains battery)
- ❌ Information overload (too many metrics at once)
- ❌ Gamification that creates anxiety (sleep shouldn't be stressful)
- ❌ Dark patterns (forcing premium features, hiding settings)

---

## Design System Selection

### Chosen Style: **Soft UI Evolution**
**Rationale:**
- Modern, professional aesthetic suitable for health/wellness
- WCAG AA+ accessibility built-in (better than Neumorphism)
- Subtle depth without overwhelming shadows
- Proven for health apps, meditation platforms, enterprise wellness tools
- Better contrast than pure Neumorphism, cleaner than Organic Biophilic

### Alternative Considered: E-Ink/Paper
- **Pros:** WCAG AAA, extremely calm, minimalist
- **Cons:** May feel too sparse for feature-rich app, limited visual hierarchy

### Pattern: Custom Dashboard (Not App Store Landing)
- **Primary View:** Dashboard with sleep summary, debt visualization, energy curve
- **Not Using:** App store marketing patterns (we're building the app, not marketing it)

---

## Color System

### Light Mode Palette

#### Primary Colors
```
Primary (Calm Blue):     #0891B2  // Main actions, headers
Secondary (Sky Blue):    #22D3EE  // Secondary actions, highlights
Accent (Health Green):   #059669  // Success, positive trends
CTA (Warm Orange):       #F97316  // Critical actions (sleep now, start tracking)
```

#### Backgrounds & Surfaces
```
Background:              #FAFBFC  // App background (soft off-white)
Surface:                 #FFFFFF  // Cards, dialogs, elevated content
Surface Variant:         #F1F5F9  // Alternate sections, disabled states
```

#### Text Colors
```
Text Primary:            #0F172A  // Headings, primary content
Text Secondary:          #475569  // Body text, descriptions
Text Tertiary:           #94A3B8  // Hints, placeholders, metadata
Text Disabled:           #CBD5E1  // Disabled states
```

#### Semantic Colors
```
Success:                 #10B981  // Good sleep, goals met
Warning:                 #F59E0B  // Mild sleep debt, attention needed
Error:                   #EF4444  // Severe debt, critical issues
Info:                    #3B82F6  // Tips, educational content
```

#### Borders & Dividers
```
Border:                  #E2E8F0  // Card borders, dividers
Border Hover:            #CBD5E1  // Interactive borders on hover
```

#### Contrast Ratios (WCAG AA)
- Text Primary on Background: **13.2:1** ✓ AAA
- Text Secondary on Background: **7.8:1** ✓ AAA
- Primary on Background: **4.8:1** ✓ AA
- CTA on Background: **4.7:1** ✓ AA

---

### Dark Mode Palette

#### Primary Colors (Adjusted for Dark)
```
Primary (Bright Cyan):   #22D3EE  // Vibrant on dark (was secondary in light)
Secondary (Soft Blue):   #60A5FA  // Muted blue for accents
Accent (Mint Green):     #34D399  // Success, positive (lighter than light mode)
CTA (Warm Coral):        #FB923C  // Less intense orange for dark
```

#### Backgrounds & Surfaces
```
Background:              #0F172A  // Deep slate (not true black - easier on eyes)
Surface:                 #1E293B  // Cards, dialogs (slightly lighter)
Surface Variant:         #334155  // Alternate sections, hover states
```

#### Text Colors (Light on Dark)
```
Text Primary:            #F8FAFC  // Near white for headings
Text Secondary:          #CBD5E1  // Muted for body text
Text Tertiary:           #64748B  // Darkened for hints/metadata
Text Disabled:           #475569  // Very muted for disabled
```

#### Semantic Colors (Dark Mode Variants)
```
Success:                 #34D399  // Brighter green for visibility
Warning:                 #FBBF24  // Softer yellow-orange
Error:                   #F87171  // Lighter red (less harsh)
Info:                    #60A5FA  // Lighter blue for readability
```

#### Borders & Dividers
```
Border:                  #334155  // Subtle borders
Border Hover:            #475569  // Interactive states
```

#### Contrast Ratios (WCAG AA on Dark)
- Text Primary on Background: **13.5:1** ✓ AAA
- Text Secondary on Background: **8.1:1** ✓ AAA
- Primary on Background: **5.2:1** ✓ AA
- CTA on Background: **5.0:1** ✓ AA

---

### Color Semantic Tokens (Flutter)
```dart
// Use semantic names, not direct colors in code
Colors.primary           // Changes based on theme
Colors.onPrimary         // Contrasting text on primary
Colors.surface           // Card/dialog background
Colors.onSurface         // Text on surface
Colors.background        // App background
Colors.onBackground      // Text on background
Colors.error             // Error states
Colors.onError           // Text on error
```

---

## Typography

### Font Family
**Google Fonts:** [Lora + Raleway Pairing](https://fonts.google.com/share?selection.family=Lora:wght@400;500;600;700|Raleway:wght@300;400;500;600;700)

```
Headings: Lora (Serif)
- Warm, calm, approachable
- Used for: Page titles, section headers, sleep insights
- Weights: 400 (Regular), 500 (Medium), 600 (SemiBold), 700 (Bold)

Body: Raleway (Sans-Serif)
- Clean, modern, highly readable
- Used for: Body text, buttons, labels, data
- Weights: 300 (Light), 400 (Regular), 500 (Medium), 600 (SemiBold), 700 (Bold)
```

### Type Scale (Flutter TextTheme)

```dart
// Light Mode Typography
displayLarge:    Lora 57px Bold      // Rare, splash screens
displayMedium:   Lora 45px Bold      // Hero headings
displaySmall:    Lora 36px SemiBold  // Page titles

headlineLarge:   Lora 32px SemiBold  // Section headers
headlineMedium:  Lora 28px Medium    // Card headers
headlineSmall:   Lora 24px Medium    // Subsection headers

titleLarge:      Raleway 22px Medium // List titles
titleMedium:     Raleway 16px Medium // Card titles
titleSmall:      Raleway 14px Medium // Compact titles

bodyLarge:       Raleway 16px Regular  // Primary body text
bodyMedium:      Raleway 14px Regular  // Secondary body text
bodySmall:       Raleway 12px Regular  // Captions, metadata

labelLarge:      Raleway 14px SemiBold // Buttons, tabs
labelMedium:     Raleway 12px SemiBold // Small buttons
labelSmall:      Raleway 11px SemiBold // Tiny labels
```

### Line Heights & Letter Spacing
```
Headings (Lora):     Line height 1.2, Letter spacing -0.5px
Body (Raleway):      Line height 1.6, Letter spacing 0px
Labels (Raleway):    Line height 1.4, Letter spacing 0.5px (all caps)
```

### Accessibility
- Minimum body text size: **14px** (16px preferred)
- Minimum contrast: **4.5:1** for normal text, **3:1** for large text (24px+)
- Line height: **1.5 minimum** for body text (better readability)
- Paragraph spacing: **1em** between paragraphs

---

## Component Library

### 1. Buttons

#### Primary Button
**Light Mode:**
```
Background: #0891B2 (Primary)
Text: #FFFFFF
Border Radius: 12px
Padding: 12px 24px
Height: 48px
Font: Raleway 16px SemiBold

Hover State:  
  - Background: #0E7490 (darker)
  - Elevation: 2dp → 4dp
  - Transition: 200ms ease

Pressed State:
  - Background: #155E75 (darkest)
  - Elevation: 1dp
  - Scale: 0.98
```

**Dark Mode:**
```
Background: #22D3EE (Primary Dark)
Text: #0F172A (dark text on bright)
(Same dimensions and states)
```

#### Secondary Button
```
Background: Transparent
Border: 2px solid #0891B2 (Primary)
Text: #0891B2
(Same dimensions as primary)

Hover: Background: #0891B20D (10% opacity)
```

#### Text Button (Low emphasis)
```
Background: Transparent
Text: #0891B2
Padding: 8px 16px
Height: 40px

Hover: Background: #0891B20D
```

---

### 2. Cards

#### Standard Card
**Light Mode:**
```
Background: #FFFFFF (Surface)
Border: 1px solid #E2E8F0
Border Radius: 16px
Padding: 16px
Shadow: 0px 1px 3px rgba(0,0,0,0.06)

Hover State (if interactive):
  - Elevation: 2dp → 4dp
  - Border: #CBD5E1
  - Transition: 200ms ease
```

**Dark Mode:**
```
Background: #1E293B (Surface)
Border: 1px solid #334155
Shadow: 0px 1px 3px rgba(0,0,0,0.3)
```

#### Elevated Card (Important Info)
```
Light: Shadow 4dp, no border
Dark: Shadow 6dp, subtle glow
```

#### Outlined Card (Secondary Info)
```
Light: Border 2px, no shadow
Dark: Border 2px, no shadow
```

---

### 3. Input Fields

#### Text Input
**Light Mode:**
```
Background: #FFFFFF
Border: 1px solid #E2E8F0
Border Radius: 12px
Height: 48px
Padding: 12px 16px
Font: Raleway 16px Regular
Placeholder: #94A3B8 (Text Tertiary)

Focus State:
  - Border: 2px solid #0891B2 (Primary)
  - Shadow: 0px 0px 0px 4px #0891B21A (20% opacity ring)

Error State:
  - Border: 2px solid #EF4444 (Error)
  - Shadow: 0px 0px 0px 4px #EF44441A
```

**Dark Mode:**
```
Background: #1E293B (Surface)
Border: 1px solid #334155
(Same states with dark theme colors)
```

#### Time Picker (Custom for Sleep)
```
Circular dial for hours/minutes
Primary color for selected time
Soft UI depth for unselected times
Support 12h and 24h formats
```

#### Date Picker (Calendar View)
```
Month navigation with arrows
Today highlighted with primary color
Selected date: Primary background + white text
Past dates available (for manual entry)
```

---

### 4. Navigation

#### Bottom Navigation Bar
**Light Mode:**
```
Background: #FFFFFF
Height: 64px (includes safe area)
Border Top: 1px solid #E2E8F0
Items: 5 max (Dashboard, History, Insights, Library, Settings)

Active Item:
  - Icon: #0891B2 (Primary)
  - Label: Raleway 12px SemiBold #0891B2
  - Indicator: 3px bar above icon

Inactive Item:
  - Icon: #94A3B8 (Text Tertiary)
  - Label: Raleway 12px Medium #94A3B8
```

**Dark Mode:**
```
Background: #1E293B (Surface)
Border Top: 1px solid #334155
(Same structure with dark colors)
```

#### Top App Bar
```
Background: Transparent (blurs background)
Height: 56px + status bar
Title: Lora 24px SemiBold
Actions: Icon buttons (24x24px tap target 48x48px)
Elevation: 0dp (flat), 4dp when scrolled
```

#### Tab Bar (for switching views)
```
Background: Surface
Height: 48px
Tab: Raleway 14px SemiBold
Active: Primary color underline (3px)
Inactive: Text Tertiary
Scrollable if >4 tabs
```

---

### 5. Data Visualization

#### Sleep Chart (Timeline)
```
Type: Area chart with gradient fill
X-Axis: Time (horizontal)
Y-Axis: Sleep stages (REM, Deep, Light, Awake)
Colors: 
  - Deep Sleep: #059669 (Accent Green)
  - Light Sleep: #22D3EE (Secondary)
  - REM Sleep: #3B82F6 (Info Blue)
  - Awake: #F97316 (CTA Orange)
Grid: Subtle, #E2E8F0 (light) / #334155 (dark)
Tooltip on tap: Show duration and stage
```

#### Sleep Debt Gauge
```
Type: Circular progress / donut chart
Range: -3h to +3h
Colors:
  - Debt (negative): #EF4444 (Error)
  - Balanced (0 ± 30min): #10B981 (Success)
  - Surplus (positive): #3B82F6 (Info)
Center Text: Current debt (e.g., "-1h 30m")
Background ring: #E2E8F0 (light) / #334155 (dark)
```

#### Energy Prediction Curve
```
Type: Line chart with shaded region
X-Axis: 24 hours
Y-Axis: Energy level (0-100%)
Line Color: #0891B2 (Primary)
Fill: Gradient from Primary (50% opacity) to transparent
Peak Annotations: Icons for optimal workout/focus times
Current Time: Vertical line (#F97316)
```

#### Weekly Sleep Stats (Bar Chart)
```
Type: Vertical bar chart
Bars: One per day (7 days)
Height: Hours slept
Target Line: 8h horizontal dashed line (#10B981)
Above Target: Success color
Below Target: Warning/Error color
Label: Day abbreviation (M, T, W, etc.)
```

---

### 6. Lists & Tiles

#### Sleep Entry Tile (History List)
```
Layout: 
  [Icon] [Date + Duration] [Sleep Debt Badge] [Arrow]
  
Height: 72px
Padding: 16px
Separator: 1px solid #E2E8F0

Icon: Moon/Sun (32x32px) in Primary color
Date: Lora 16px Medium #0F172A
Duration: Raleway 14px Regular #475569
Badge: Pill shape, background based on debt
Arrow: Chevron right #94A3B8
```

#### Settings Tile
```
Layout:
  [Icon] [Title + Subtitle] [Action]

Height: 56px
Icon: 24x24px in Primary color
Title: Raleway 16px Medium
Subtitle: Raleway 14px Regular (Tertiary)
Action: Switch / Chevron / Badge
```

---

### 7. Modals & Dialogs

#### Alert Dialog
```
Background: Surface
Border Radius: 20px
Padding: 24px
Max Width: 320px (mobile)

Title: Lora 20px SemiBold
Content: Raleway 16px Regular (line height 1.5)
Actions: Row of buttons (right-aligned)

Shadow: 8dp (elevated above content)
Backdrop: Black 40% opacity
```

#### Bottom Sheet (for input/selection)
```
Background: Surface
Border Radius: 20px (top corners only)
Handle: 32x4px rounded bar, #CBD5E1
Max Height: 90vh
Padding: 16px

Scrollable content if exceeds height
Safe area insets respected
Swipe down to dismiss
```

#### Full-Screen Modal (for onboarding)
```
Background: Background color (full screen)
Close Button: Top-left, 48x48px tap target
Content: Scrollable, max-width 600px centered
Navigation: Dots indicator at bottom
CTA: Fixed at bottom with safe area
```

---

### 8. Badges & Chips

#### Badge (Sleep Debt Indicator)
```
Small Debt (-30min to 0):
  - Background: #10B98120 (Success 20% opacity)
  - Text: #059669 (Accent)
  - Icon: Checkmark

Medium Debt (-1h to -30min):
  - Background: #F59E0B20 (Warning 20%)
  - Text: #F59E0B
  - Icon: Alert triangle

High Debt (<-1h):
  - Background: #EF444420 (Error 20%)
  - Text: #EF4444
  - Icon: Exclamation

Border Radius: 16px
Padding: 4px 12px
Font: Raleway 12px SemiBold
Height: 24px
```

#### Chip (Tag/Category)
```
Background: #0891B20D (Primary 10% opacity)
Text: #0891B2 (Primary)
Border Radius: 20px
Padding: 6px 12px
Font: Raleway 14px Medium
Height: 32px

With Close Icon:
  - Add 24x24px X button
  - Padding-right: 4px
```

---

### 9. Icons

#### Icon System
```
Library: Material Icons (Flutter default)
Size: 24x24px standard, 20px small, 32px large
Stroke: 2px (if outlined style)
Color: Inherits from context or explicit

Common Icons:
  - Dashboard: home / dashboard
  - Sleep: bedtime / nights_stay
  - History: history / calendar_today
  - Insights: insights / trending_up
  - Settings: settings
  - Add: add_circle / add
  - Edit: edit / edit_outlined
  - Delete: delete / delete_outlined
  - Info: info / info_outlined
  - Success: check_circle
  - Warning: warning
  - Error: error
  - Menu: menu
  - Close: close
  - Search: search
```

#### Custom Illustrations
```
Onboarding: Hand-drawn SVG illustrations
  - Simple, 2-3 colors max
  - Friendly, approachable style
  - Match primary/accent colors
  
Empty States: Minimalist line art
  - Neutral gray (#94A3B8)
  - Icon + Text + CTA pattern
  
Achievement Badges: Colorful, celebratory
  - Use success colors
  - Subtle animations
```

---

### 10. Loading States

#### Skeleton Loader (for data fetching)
```
Light Mode:
  - Background: #F1F5F9
  - Shimmer: Linear gradient #E2E8F0 → #F8FAFC → #E2E8F0
  - Animation: 1.5s ease-in-out infinite

Dark Mode:
  - Background: #1E293B
  - Shimmer: #334155 → #475569 → #334155

Shapes: Match actual content (cards, lists, charts)
```

#### Progress Indicator
```
Circular (indeterminate):
  - Color: Primary
  - Size: 40x40px
  - Stroke: 4px

Linear (determinate):
  - Height: 4px
  - Background: #E2E8F0 (light) / #334155 (dark)
  - Progress: Primary color
  - Border Radius: 2px
```

#### Pull-to-Refresh
```
Custom indicator:
  - Icon: Rotating moon/sun
  - Color: Primary
  - Haptic feedback on trigger
```

---

## Screen Layouts

### 1. Onboarding Screens (3-4 screens)

#### Screen 1: Welcome
```
Layout:
  - Full-screen illustration (60% height)
  - Title: "Welcome to Rise Sleep Tracker"
  - Subtitle: "Track your sleep, pay off sleep debt, feel amazing"
  - CTA: "Get Started" (Primary button)
  - Skip: "Skip" (Text button, top-right)

Illustration: Person sleeping peacefully (Soft UI style)
Colors: Use primary + accent
```

#### Screen 2: Set Your Goal
```
Layout:
  - Icon: Target/Goal (32x32px)
  - Question: "What's your ideal sleep duration?"
  - Slider: 6h to 10h (default 8h)
  - Helper text: "We'll help you reach this goal"
  - CTA: "Continue"
  - Back: Arrow (top-left)

Interaction:
  - Haptic feedback on slider
  - Update text dynamically
```

#### Screen 3: Notifications Permission
```
Layout:
  - Illustration: Bell/Notification icon
  - Title: "Never miss your bedtime"
  - List of benefits (checkmarks):
    • Gentle bedtime reminders
    • Smart wake-up alarms
    • Daily sleep insights
  - CTA: "Enable Notifications"
  - Skip: "Maybe Later"

System Permission: Request after user taps CTA
```

---

### 2. Dashboard (Home Screen)

```
Layout (Scroll View):

┌─────────────────────────────┐
│ [Top Bar]                   │ ← Transparent, blurred
│   "Good Morning, Alex"      │ ← Personalized greeting
│   [Settings Icon]           │
├─────────────────────────────┤
│                             │
│ [Sleep Debt Card]           │ ← Large, prominent
│   "You owe: -1h 30m"        │ ← Big number
│   [Circular gauge]          │
│   "2 good nights to zero"   │ ← Motivational
│                             │
├─────────────────────────────┤
│                             │
│ [Last Night Summary]        │ ← Card
│   Date: "Last night"        │
│   Duration: "7h 30m"        │
│   Quality: Good (badge)     │
│   [Mini sleep chart]        │
│   "Tap to edit" →           │
│                             │
├─────────────────────────────┤
│                             │
│ [Energy Prediction]         │ ← Card
│   "Your Energy Today"       │
│   [Curve chart: 24h]        │
│   Peak: 2:00 PM ⚡          │
│   Dip: 8:00 PM 😴          │
│                             │
├─────────────────────────────┤
│                             │
│ [Quick Actions]             │ ← 2x2 Grid
│   [Log Sleep] [Smart Alarm] │
│   [Sounds] [Insights]       │
│                             │
├─────────────────────────────┤
│                             │
│ [Daily Insight]             │ ← Card
│   "💡 Did you know?"        │
│   "Your best sleep window   │
│    is 10:30 PM - 6:30 AM"   │
│   "Learn more →"            │
│                             │
└─────────────────────────────┘

[Bottom Nav: Dashboard (active) | History | Insights | Library | Settings]
```

**Interactions:**
- Pull-to-refresh: Update sleep debt and energy
- Tap Sleep Debt Card: Go to detailed debt screen
- Tap Last Night: Edit sleep entry
- Tap Energy Chart: Full-screen energy analysis
- Quick Actions: Navigate to respective features

---

### 3. Sleep Log Screen (Manual Entry)

```
Layout:

┌─────────────────────────────┐
│ [< Back]  "Log Sleep"       │
├─────────────────────────────┤
│                             │
│ [Date Picker]               │
│   "When did you sleep?"     │
│   [Calendar icon] Dec 15    │ ← Tap to open calendar
│                             │
├─────────────────────────────┤
│                             │
│ [Bedtime]                   │
│   "Bedtime"                 │
│   [Clock icon] 10:30 PM     │ ← Tap for time picker
│                             │
├─────────────────────────────┤
│                             │
│ [Wake Time]                 │
│   "Wake up time"            │
│   [Sun icon] 6:00 AM        │ ← Tap for time picker
│                             │
├─────────────────────────────┤
│                             │
│ [Calculated Duration]       │ ← Auto-calculated
│   "Total Sleep"             │
│   7h 30m                    │ ← Large, prominent
│                             │
├─────────────────────────────┤
│                             │
│ [Sleep Quality] (Optional)  │
│   "How did you sleep?"      │
│   ⭐⭐⭐⭐⭐ (1-5 stars)      │
│                             │
├─────────────────────────────┤
│                             │
│ [Notes] (Optional)          │
│   "Add notes"               │
│   [Text area]               │
│   "e.g., woke up once..."   │
│                             │
├─────────────────────────────┤
│                             │
│ [Save Button]               │ ← Fixed at bottom
│   "Save Sleep Entry"        │
│                             │
└─────────────────────────────┘
```

**Validation:**
- Bedtime must be before wake time (handle cross-midnight)
- Max sleep: 16 hours (warn if exceeded)
- Min sleep: 1 hour (warn if too short)

---

### 4. History Screen (Past Sleep Entries)

```
Layout:

┌─────────────────────────────┐
│ "Sleep History"             │
│ [Filter: Week▾] [Search 🔍] │ ← Dropdown + search
├─────────────────────────────┤
│                             │
│ [Weekly Stats Card]         │
│   Avg: 7h 45m/night         │
│   Total: 54h 15m            │
│   [Bar Chart: 7 days]       │
│                             │
├─────────────────────────────┤
│ [List: Recent Entries]      │
│                             │
│ ┌─────────────────────────┐ │
│ │ 🌙 Dec 15 (Yesterday)   │ │
│ │ 7h 30m  [-30m] 😴      │ │ ← Debt badge
│ │                      >  │ │
│ └─────────────────────────┘ │
│                             │
│ ┌─────────────────────────┐ │
│ │ 🌙 Dec 14               │ │
│ │ 8h 15m  [+15m] 😊      │ │
│ │                      >  │ │
│ └─────────────────────────┘ │
│                             │
│ ┌─────────────────────────┐ │
│ │ 🌙 Dec 13               │ │
│ │ 6h 45m  [-1h 15m] 😫   │ │
│ │                      >  │ │
│ └─────────────────────────┘ │
│                             │
│ [Load More...]              │
│                             │
└─────────────────────────────┘

[Bottom Nav: Dashboard | History (active) | ...]
```

**Interactions:**
- Tap entry: View/edit details
- Swipe left: Delete (with confirmation)
- Filter: Last 7 days / 30 days / 3 months / All
- Search: Find by date or notes

---

### 5. Insights Screen (Analytics)

```
Layout (Tabs):

┌─────────────────────────────┐
│ "Insights"                  │
│ [Trends] [Recommendations]  │ ← Tabs
├─────────────────────────────┤
│                             │
│ === TRENDS TAB ===          │
│                             │
│ [Sleep Trend Chart]         │
│   Last 30 days              │
│   [Line chart]              │
│   Avg: 7h 30m ↑ 15m        │ ← Trend arrow
│                             │
├─────────────────────────────┤
│                             │
│ [Circadian Rhythm]          │
│   "Your Chronotype"         │
│   🦉 Night Owl              │ ← Detected type
│   Optimal bedtime: 11 PM    │
│                             │
├─────────────────────────────┤
│                             │
│ [Consistency Score]         │
│   78/100                    │
│   [Progress bar]            │
│   "You're consistent 5/7    │
│    nights"                  │
│                             │
├─────────────────────────────┤
│                             │
│ === RECOMMENDATIONS TAB === │
│                             │
│ [Personalized Tips]         │
│                             │
│ ✅ Go to bed by 10:30 PM    │
│    to pay off debt          │
│                             │
│ ⏰ Set bedtime reminder     │
│    at 10:00 PM              │
│                             │
│ 🧘 Try 5-min meditation     │
│    before bed               │
│                             │
│ ☀️ Get sunlight in AM       │
│    for better circadian     │
│                             │
└─────────────────────────────┘
```

---

### 6. Settings Screen

```
Layout (Grouped List):

┌─────────────────────────────┐
│ [< Back]  "Settings"        │
├─────────────────────────────┤
│                             │
│ === ACCOUNT ===             │
│ [Profile]                   │
│   Name, Email, Avatar    >  │
│                             │
│ [Subscription]              │ ← If freemium
│   Free Plan → Upgrade    >  │
│                             │
├─────────────────────────────┤
│ === SLEEP SETTINGS ===      │
│                             │
│ [Sleep Goal]                │
│   8 hours/night          >  │
│                             │
│ [Bedtime Reminder]          │
│   [Toggle: ON]  10:00 PM >  │
│                             │
│ [Smart Alarm]               │
│   [Toggle: OFF]          >  │
│                             │
├─────────────────────────────┤
│ === PREFERENCES ===         │
│                             │
│ [Theme]                     │
│   Auto (System)          >  │ ← Light/Dark/Auto
│                             │
│ [Time Format]               │
│   12-hour                >  │
│                             │
│ [Week Starts On]            │
│   Monday                 >  │
│                             │
├─────────────────────────────┤
│ === ADVANCED ===            │
│                             │
│ [Data & Privacy]         >  │
│ [Export Data]            >  │
│ [Delete Account]         >  │
│                             │
├─────────────────────────────┤
│ === ABOUT ===               │
│                             │
│ [Help & Support]         >  │
│ [Privacy Policy]         >  │
│ [Terms of Service]       >  │
│ [Version 1.0.0]             │
│                             │
└─────────────────────────────┘
```

---

## Animation & Interactions

### General Principles
- **Subtle, not showy** - Sleep app should feel calm
- **Fast & responsive** - 200-300ms max for most transitions
- **Purpose-driven** - Every animation should serve a function
- **Respect preferences** - Honor `prefers-reduced-motion`

---

### Micro-Interactions

#### Button Press
```
Duration: 150ms
Effect: Scale 1.0 → 0.96 → 1.0
Haptic: Light impact
Easing: Ease-in-out
```

#### Card Tap
```
Duration: 200ms
Effect: 
  - Elevation: 2dp → 4dp
  - Scale: 1.0 → 1.02 → 1.0
  - Border color change
Easing: Ease-out
```

#### Toggle Switch
```
Duration: 250ms
Effect:
  - Thumb slides left/right
  - Background color fades
  - Haptic: Selection feedback
Easing: Spring (bounce)
```

#### Input Focus
```
Duration: 200ms
Effect:
  - Border grows from 1px to 2px
  - Ring appears (0 → 4px)
  - Label color change
Easing: Ease-out
```

---

### Page Transitions

#### Screen Navigation (Push/Pop)
```
Duration: 300ms
Effect:
  - New screen slides in from right
  - Old screen slides out to left
  - Slight fade overlay
Easing: Decelerate curve
```

#### Modal Presentation
```
Duration: 250ms
Effect:
  - Modal slides up from bottom
  - Backdrop fades in (0 → 0.4 opacity)
  - Slight scale (0.9 → 1.0)
Easing: Ease-out
```

#### Tab Switch
```
Duration: 200ms
Effect:
  - Content cross-fade
  - Indicator slides to new tab
  - No vertical movement
Easing: Ease-in-out
```

---

### Data Animations

#### Chart Load
```
Duration: 600ms
Effect:
  - Bars/lines draw from 0 to value
  - Stagger: 50ms delay between elements
  - Fade in grid/axes
Easing: Ease-out
```

#### Sleep Debt Gauge
```
Duration: 800ms
Effect:
  - Arc fills from 0 to current value
  - Number counts up
  - Color transitions based on value
Easing: Decelerate curve
```

#### List Items (Stagger)
```
Duration: 400ms
Effect:
  - Items fade in + slide up
  - Stagger: 80ms per item
  - Max 5 items animated (rest appear instantly)
Easing: Ease-out
```

---

### Loading States

#### Skeleton Animation
```
Duration: 1500ms
Effect:
  - Shimmer sweeps left to right
  - Gradient: transparent → semi-opaque → transparent
  - Infinite loop
Easing: Ease-in-out
```

#### Pull-to-Refresh
```
Stages:
  1. Pull down (0-60px): Icon rotates 0-180°
  2. Release threshold (60px): Haptic, icon completes 360°
  3. Loading: Icon spins continuously
  4. Complete: Icon → checkmark, fade out

Duration: 300ms transitions
Easing: Spring
```

---

### Gesture Interactions

#### Swipe to Delete
```
Threshold: 80px
Effect:
  - Item slides left
  - Delete button reveals from right
  - Red background appears
  - Haptic on threshold
Reset: Snap back if < threshold
Delete: Fade out + collapse if confirmed
```

#### Long Press (Context Menu)
```
Trigger: 500ms hold
Effect:
  - Item scales 1.0 → 1.05
  - Haptic: Medium impact
  - Context menu fades in above item
Menu Options: Edit, Delete, Share
```

---

### Accessibility Animations

#### Reduced Motion Mode
```dart
// Respect system preferences
final bool reduceMotion = MediaQuery.of(context).disableAnimations;

if (reduceMotion) {
  // Instant transitions, no animations
  duration = Duration.zero;
} else {
  // Normal animations
  duration = Duration(milliseconds: 300);
}
```

#### Focus Indicators (Keyboard Navigation)
```
Duration: 200ms
Effect:
  - 3px solid outline in Primary color
  - 2px offset from element
  - High contrast (4.5:1 minimum)
Persist: While focused
```

---

## Accessibility

### WCAG 2.1 AA Compliance (Minimum)
**Target: WCAG 2.1 AAA for text content**

---

### Color Contrast

#### Light Mode
```
✅ Text Primary on Background:    13.2:1  (AAA)
✅ Text Secondary on Background:   7.8:1   (AAA)
✅ Text Tertiary on Background:    4.7:1   (AA Large)
✅ Primary on Background:          4.8:1   (AA)
✅ CTA on Background:              4.7:1   (AA)
✅ Success on Background:          4.9:1   (AA)
✅ Error on Background:            4.6:1   (AA)
```

#### Dark Mode
```
✅ Text Primary on Background:    13.5:1  (AAA)
✅ Text Secondary on Background:   8.1:1   (AAA)
✅ Text Tertiary on Background:    4.9:1   (AA Large)
✅ Primary on Background:          5.2:1   (AA)
✅ CTA on Background:              5.0:1   (AA)
```

**Tools for Verification:**
- [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/)
- Flutter package: `flutter_contrast_checker`

---

### Touch Targets

```
Minimum Target Size: 48x48 dp (Material Design)
Recommended: 48x48 dp for all interactive elements
Spacing: 8dp minimum between targets

Examples:
  - Buttons: 48dp height minimum
  - Icons: 24x24px icon in 48x48dp hit area
  - List items: 56dp height minimum (with icon)
  - Tab bar items: 48dp width minimum
```

---

### Keyboard Navigation

#### Tab Order
```
- Top to bottom, left to right
- Skip hidden/disabled elements
- Trap focus in modals/dialogs
- Escape key closes modals
```

#### Focus Indicators
```
- Always visible (3px outline)
- High contrast (Primary color)
- Applies to: Buttons, links, inputs, list items
- Never remove focus outline (:focus-visible)
```

---

### Screen Readers

#### Semantic HTML/Widgets
```dart
// Use semantic widgets
Semantics(
  label: 'Sleep for 8 hours',
  button: true,
  child: ElevatedButton(...),
)

// Announce important changes
LiveRegion(
  child: Text('Sleep debt updated: -1h 30m'),
)
```

#### Image Descriptions
```
- All icons have labels (Material Icons)
- Decorative images: excludeFromSemantics: true
- Informative images: Provide alt text
```

#### Form Labels
```
- Every input has a label
- Error messages announced
- Required fields indicated (not just with color)
```

---

### Reduced Motion

```dart
// Respect system preference
final bool reduceMotion = MediaQuery.of(context)
    .disableAnimations;

// Disable unnecessary animations
AnimatedOpacity(
  duration: reduceMotion 
    ? Duration.zero 
    : Duration(milliseconds: 300),
  ...
)
```

---

### Font Scaling

```dart
// Respect user text size preference
Text(
  'Sleep Debt',
  style: Theme.of(context).textTheme.headlineMedium,
  // Will scale with system settings
)

// Test at 200% scale
// Ensure layouts don't break
```

---

### Color Blindness

#### Avoid Color-Only Information
```
❌ BAD:  Red text for error (color only)
✅ GOOD: Red text + error icon + error label

❌ BAD:  Green bar for success
✅ GOOD: Green bar + checkmark + "Good sleep"
```

#### Use Patterns/Shapes
```
- Charts: Use different shapes, not just colors
- Status: Use icons + text + color
- Graphs: Use patterns/textures for areas
```

---

### Accessibility Checklist

```
☐ All contrast ratios meet WCAG AA (4.5:1 text, 3:1 UI)
☐ Touch targets ≥ 48x48 dp
☐ Focus indicators visible and high contrast
☐ Semantic widgets used (Semantics, labels)
☐ Images have alt text or excludeFromSemantics
☐ Form inputs have labels and error messages
☐ Keyboard navigation works (tab order, focus trap)
☐ Screen reader tested (TalkBack, VoiceOver)
☐ Reduced motion respected
☐ Font scaling works (test at 200%)
☐ Color not sole indicator of information
☐ Sufficient spacing between interactive elements
```

---

## Stitch Prompts (Rapid Prototyping)

**Tool:** Google Stitch AI UI Design Tool  
**Documentation:** https://stitch.new

---

### Global Note — Bottom Navigation Bar (applies to ALL screen prompts)
```
Every screen that is not an onboarding or auth flow must include a fixed bottom navigation bar with exactly 5 items in this order:

  1. Dashboard   (icon: house/home)
  2. History     (icon: calendar/list)
  3. Insights    (icon: chart/analytics)
  4. Library     (icon: book/library)
  5. Settings    (icon: gear/cog)

Light Mode spec:
  - Bar background: #FFFFFF, 1px border-top #E2E8F0, height 64dp
  - Active item: icon + label in #0891B2, 3px top indicator bar #0891B2
  - Inactive items: icon + label in #94A3B8
  - Font: Raleway 11px, active SemiBold / inactive Regular

Dark Mode spec:
  - Bar background: #1E293B, 1px border-top #334155, height 64dp
  - Active item: icon + label in #22D3EE, 3px top indicator bar #22D3EE
  - Inactive items: icon + label in #64748B
  - Font: Raleway 11px, active SemiBold / inactive Regular

Each prompt specifies which tab is active. The following screens do NOT have a bottom nav: Onboarding (4, 5, 6), Login (7), Sign Up (8), Forgot Password (21), Edit Profile (22), Splash Screen (23), Premium Paywall (18), and Design System style guide (0).
```

---

### Prompt Template Structure
```
1. Product Context (1-2 sentences)
2. Screen Name & Purpose
3. Design System (Rise UI v1.0) & Visual Style
4. Layout Description (top to bottom)
5. Color Palette (specific hex codes)
6. Typography (font names, sizes)
7. Interactive Elements
8. Responsive Behavior (if web)
9. Accessibility Notes
```

---

### Prompt 0: Design System Style Guide

**Part A — Light Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Design System Style Guide — Light Mode
Purpose: A scrollable reference sheet showcasing all design tokens, component states, Typography scale, color palette, and data visualization styles used across the app. Used as a living style guide for developers and designers.

Visual Style: Soft UI Evolution — clean, professional wellness aesthetic. Subtle depth with soft shadows (0px 1px 3px rgba(0,0,0,0.06)), rounded corners everywhere (12–20px radius), calm pastel colors, white card surfaces on off-white background. Think premium health app meets editorial publishing.

Layout (Mobile, 375x812px — long scrollable page, no bottom nav):

SECTION 1 — Header:
  - Page title: "Rise UI" — Lora 28px SemiBold, color #0F172A
  - Subtitle: "Light Mode · v1.0" — Raleway 14px Regular, color #475569
  - Divider line: 1px solid #E2E8F0

SECTION 2 — Color Palette:
  - Section label: "COLOR TOKENS" — Raleway 11px SemiBold uppercase, color #94A3B8, letter-spacing 1.5px
  - Render 2-column grid of color swatches, each swatch 80x56px with 12px border radius:
    Row 1: Primary #0891B2 (label: "Primary"), Secondary #22D3EE (label: "Secondary")
    Row 2: Accent #059669 (label: "Accent"), CTA #F97316 (label: "CTA Orange")
    Row 3: Background #FAFBFC (label: "Background") with 1px border #E2E8F0, Surface #FFFFFF (label: "Surface") with 1px border
    Row 4: Text Primary #0F172A (label: "Text Primary"), Text Secondary #475569 (label: "Secondary Text")
    Row 5: Success #10B981 (label: "Success"), Warning #F59E0B (label: "Warning")
    Row 6: Error #EF4444 (label: "Error"), Info #3B82F6 (label: "Info")
    Row 7: Border #E2E8F0 (label: "Border"), Surface Variant #F1F5F9 (label: "Surface Variant")
  - Below each swatch: hex code in Raleway 11px, token name in Raleway 10px Tertiary

SECTION 3 — Typography Scale:
  - Section label: "TYPOGRAPHY" — same style as above
  - Show each type style as a live text sample with label and specs:
    • displayLarge — Lora 57px Bold — sample: "Rise" — label: "Display Large · Lora 57 Bold"
    • displaySmall — Lora 36px SemiBold — sample: "Sleep Dashboard" — label: "Display Small · Lora 36 SemiBold"
    • headlineLarge — Lora 32px SemiBold — sample: "Sleep Debt" — label: "Headline Large · Lora 32 SemiBold"
    • headlineMedium — Lora 28px Medium — sample: "Last Night's Sleep" — label: "Headline Medium · Lora 28 Medium"
    • headlineSmall — Lora 24px Medium — sample: "Energy Prediction" — label: "Headline Small · Lora 24 Medium"
    • titleLarge — Raleway 22px Medium — sample: "Sleep History" — label: "Title Large · Raleway 22 Medium"
    • titleMedium — Raleway 16px Medium — sample: "Card Title" — label: "Title Medium · Raleway 16 Medium"
    • bodyLarge — Raleway 16px Regular — sample: "Your sleep debt is improving over this week" — label: "Body Large · Raleway 16 Regular"
    • bodyMedium — Raleway 14px Regular — sample: "Tap to view detailed sleep breakdown" — label: "Body Medium · Raleway 14 Regular"
    • labelLarge — Raleway 14px SemiBold — sample: "GET STARTED" — label: "Label Large · Raleway 14 SemiBold"
    • labelSmall — Raleway 11px SemiBold uppercase — sample: "SLEEP STAGE" — label: "Label Small · Raleway 11 SemiBold"
  - All samples in color #0F172A on #FAFBFC background

SECTION 4 — Buttons:
  - Section label: "BUTTONS"
  - Row 1: Primary button "Log Sleep" — background #0891B2, white text, 12px radius, 48px height, Raleway 16px SemiBold
  - Row 2: Secondary button "View History" — transparent, 2px border #0891B2, #0891B2 text, same size
  - Row 3: Text button "Skip" — no background, #0891B2 text, 40px height
  - Row 4: Disabled button "Unavailable" — background #E2E8F0, text #94A3B8
  - Row 5: CTA button "Sleep Now" — background #F97316, white text (urgent action style)
  - Under each button: state labels "Default / Hover / Pressed" as small chips

SECTION 5 — Cards:
  - Section label: "CARDS"
  - Standard Card: white surface, 1px border #E2E8F0, 16px radius, 16px padding, soft shadow — content: "Standard Card · Depth 1dp"
  - Elevated Card: white surface, no border, 4dp shadow — content: "Elevated Card · Depth 4dp"
  - Outlined Card: white surface, 2px border #0891B2, no shadow — content: "Outlined Card · Active State"
  - Sleep Debt Card (special): gradient background #0891B2→#22D3EE, white text, 16px radius — content: "-1h 30m Sleep Debt"

SECTION 6 — Form Inputs:
  - Section label: "INPUTS"
  - Default state: white bg, 1px border #E2E8F0, 12px radius, 48px height, placeholder "Enter time" in #94A3B8
  - Focus state: 2px border #0891B2, subtle focus ring rgba(8,145,178,0.10), same dimensions
  - Error state: 2px border #EF4444, focus ring rgba(239,68,68,0.10), error message below "Invalid time format"
  - Time picker preview: circular dial, 180px, Primary color for selected time

SECTION 7 — Badges & Chips:
  - Section label: "BADGES & CHIPS"
  - Good badge: pill #10B98120 bg, #059669 text, "✓ On Track"
  - Warning badge: pill #F59E0B20 bg, #F59E0B text, "⚠ -45m Debt"
  - Error badge: pill #EF444420 bg, #EF4444 text, "! -2h Debt"
  - Category chip: #0891B20D bg, #0891B2 text, "REM Sleep"
  - All badges: 16px radius, Raleway 12px SemiBold, 24px height

SECTION 8 — Data Visualization Colors:
  - Section label: "DATA VISUALIZATION"
  - Sleep stage legend swatches (same style as color palette grid):
    Deep Sleep #059669, Light Sleep #22D3EE, REM #3B82F6, Awake #F97316
  - Debt gauge colors: Debt #EF4444, Balanced #10B981, Surplus #3B82F6
  - Chart grid color: #E2E8F0

SECTION 9 — Spacing & Radius Tokens:
  - Section label: "SPACING & RADIUS"
  - Visual spacing scale as horizontal bars:
    4px, 8px, 12px, 16px, 24px, 32px, 48px — labeled with token name (xs, sm, md, lg, xl, 2xl, 3xl)
  - Border radius swatches as rounded squares:
    4px, 8px, 12px, 16px, 20px, 24px, 9999px (pill) — labeled

SECTION 10 — Bottom Navigation Preview:
  - Section label: "NAVIGATION"
  - Bottom nav bar at bottom of page: white bg, 1px border top #E2E8F0, 64px height
  - 5 items: Dashboard (active, #0891B2, 3px indicator bar), History, Insights, Library, Settings (inactive, #94A3B8)

Color Palette:
  Background: #FAFBFC
  Surface: #FFFFFF
  Primary: #0891B2
  Secondary: #22D3EE
  Accent: #059669
  CTA: #F97316
  Text Primary: #0F172A
  Text Secondary: #475569
  Text Tertiary: #94A3B8
  Border: #E2E8F0

Typography:
  Headings: Lora (serif) — Google Fonts
  Body/UI: Raleway (sans-serif) — Google Fonts
  Section labels: Raleway 11px SemiBold uppercase, letter-spacing 1.5px

Accessibility:
  - Minimum text size 14px
  - All color combinations meet WCAG AA (4.5:1 normal, 3:1 large)
  - Touch targets min 48x48px

Generate: one tall scrollable mobile screen (375px wide, ~2400px tall) as a comprehensive design system reference sheet. Clean, organized with generous spacing between sections (32px gaps). Each section header uses the uppercase label style. Use real sample values everywhere (not placeholder text like "Lorem ipsum"). Professional, publication-quality output.
```

**Part B — Dark Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Design System Style Guide — Dark Mode
Purpose: Dark mode variant of the living style guide reference sheet. Showcases all dark mode design tokens, component states, Typography scale, color palette, and data visualization styles. OLED-friendly deep slate backgrounds, not pure black.

Visual Style: Soft UI Evolution — Dark Mode. Deep slate backgrounds (#0F172A base, not #000000), surface cards in #1E293B, subtle borders in #334155. Cyan and mint primary colors that pop on dark. All shadows amplified (rgba(0,0,0,0.3)). Same rounded corners and depth system as light mode.

Layout (Mobile, 375x812px — long scrollable page, no bottom nav):

SECTION 1 — Header:
  - Dark background: #0F172A
  - Page title: "Rise UI" — Lora 28px SemiBold, color #F8FAFC
  - Subtitle: "Dark Mode · v1.0" — Raleway 14px Regular, color #CBD5E1
  - Divider line: 1px solid #334155

SECTION 2 — Color Palette:
  - Section label: "COLOR TOKENS" — Raleway 11px SemiBold uppercase, color #64748B, letter-spacing 1.5px
  - 2-column grid of color swatches (80x56px, 12px radius), all on #0F172A background:
    Row 1: Primary #22D3EE (label: "Primary"), Secondary #60A5FA (label: "Secondary")
    Row 2: Accent #34D399 (label: "Accent"), CTA #FB923C (label: "CTA Coral")
    Row 3: Background #0F172A (label: "Background") with 1px border #334155, Surface #1E293B (label: "Surface") with 1px border #334155
    Row 4: Surface Variant #334155 (label: "Surface Variant"), Text Primary #F8FAFC (label: "Text Primary") — show as swatch with dark background
    Row 5: Text Secondary #CBD5E1 (label: "Text Secondary"), Text Tertiary #64748B (label: "Muted Text")
    Row 6: Success #34D399 (label: "Success"), Warning #FBBF24 (label: "Warning")
    Row 7: Error #F87171 (label: "Error"), Info #60A5FA (label: "Info")
    Row 8: Border #334155 (label: "Border"), Border Hover #475569 (label: "Border Hover")
  - Hex codes and token names in Raleway 11px/10px, color #64748B

SECTION 3 — Typography Scale:
  - Section label: "TYPOGRAPHY"
  - Same scale as light mode but all text in dark mode colors:
    • displayLarge — Lora 57px Bold — sample: "Rise" — color #F8FAFC
    • displaySmall — Lora 36px SemiBold — sample: "Sleep Dashboard" — color #F8FAFC
    • headlineLarge — Lora 32px SemiBold — sample: "Sleep Debt" — color #22D3EE (primary on dark)
    • headlineMedium — Lora 28px Medium — sample: "Last Night's Sleep" — color #F8FAFC
    • headlineSmall — Lora 24px Medium — sample: "Energy Prediction" — color #F8FAFC
    • titleLarge — Raleway 22px Medium — sample: "Sleep History" — color #CBD5E1
    • bodyLarge — Raleway 16px Regular — sample: "Your sleep debt is improving over this week" — color #CBD5E1
    • bodyMedium — Raleway 14px Regular — sample: "Tap to view detailed sleep breakdown" — color #94A3B8
    • labelLarge — Raleway 14px SemiBold uppercase — sample: "GET STARTED" — color #22D3EE
    • labelSmall — Raleway 11px SemiBold — sample: "SLEEP STAGE" — color #64748B
  - Each row on #1E293B surface card, 12px radius, 12px padding

SECTION 4 — Buttons:
  - Section label: "BUTTONS" — all on #0F172A background
  - Primary button "Log Sleep" — background #22D3EE, text #0F172A (dark text on bright cyan), 12px radius, 48px height
  - Secondary button "View History" — transparent, 2px border #22D3EE, text #22D3EE
  - Text button "Skip" — no background, #22D3EE text
  - Disabled button "Unavailable" — background #334155, text #475569
  - CTA button "Sleep Now" — background #FB923C, text #0F172A

SECTION 5 — Cards:
  - Section label: "CARDS"
  - Standard Card: #1E293B surface, 1px border #334155, 16px radius, soft shadow rgba(0,0,0,0.3) — content: "Standard Card · Dark Surface"
  - Elevated Card: #1E293B surface, no border, amplified 6dp shadow — content: "Elevated Card · Depth 6dp"
  - Active/Outlined Card: #1E293B surface, 2px border #22D3EE, subtle cyan glow (0 0 8px rgba(34,211,238,0.15)) — content: "Active Selection"
  - Sleep Debt Card: gradient #22D3EE20→#60A5FA20 (subtle gradient overlay on #1E293B), border #22D3EE40 — content: "-1h 30m Sleep Debt" in #F8FAFC

SECTION 6 — Form Inputs:
  - Default: #1E293B bg, 1px border #334155, 12px radius, 48px height, placeholder "#64748B"
  - Focus: 2px border #22D3EE, glow ring rgba(34,211,238,0.15)
  - Error: 2px border #F87171, glow ring rgba(248,113,113,0.15), error text #F87171

SECTION 7 — Badges & Chips:
  - Good badge: #34D39920 bg, #34D399 text, "✓ On Track"
  - Warning badge: #FBBF2420 bg, #FBBF24 text, "⚠ -45m Debt"
  - Error badge: #F8717120 bg, #F87171 text, "! -2h Debt"
  - Category chip: #22D3EE15 bg, #22D3EE text, "REM Sleep"

SECTION 8 — Data Visualization Colors:
  - Section label: "DATA VISUALIZATION"
  - Sleep stage legend (dark mode variants):
    Deep Sleep #34D399, Light Sleep #22D3EE, REM #60A5FA, Awake #FB923C
  - Debt gauge: Debt #F87171, Balanced #34D399, Surplus #60A5FA
  - Chart grid: #334155
  - Chart fill gradient: Primary #22D3EE at 40% opacity → transparent

SECTION 9 — Spacing & Radius Tokens:
  - Same structure as light mode
  - All label text in #64748B
  - Spacing bars in #22D3EE (Primary)
  - Radius squares in #1E293B with #334155 border

SECTION 10 — Bottom Navigation Preview:
  - Section label: "NAVIGATION"
  - Bottom nav: #1E293B bg, 1px border top #334155, 64px height
  - Active item (Dashboard): #22D3EE icon + label, 3px #22D3EE indicator bar
  - Inactive items: #64748B icons + labels
  - Slight blurred backdrop effect visible above the nav bar

Color Palette:
  Background: #0F172A
  Surface: #1E293B
  Surface Variant: #334155
  Primary: #22D3EE
  Secondary: #60A5FA
  Accent: #34D399
  CTA: #FB923C
  Text Primary: #F8FAFC
  Text Secondary: #CBD5E1
  Text Tertiary: #64748B
  Border: #334155

Typography:
  Headings: Lora (serif) — Google Fonts
  Body/UI: Raleway (sans-serif) — Google Fonts

Accessibility:
  - OLED-safe: deep slate #0F172A, not pure #000000
  - All contrasts WCAG AA compliant on dark
  - Text Primary (#F8FAFC) on Background: 13.5:1 ratio — AAA
  - Primary (#22D3EE) on Background: 5.2:1 ratio — AA

Generate: one tall scrollable dark mobile screen (375px wide, ~2400px tall) as a comprehensive dark mode design system reference sheet. Deep slate backgrounds throughout with surface cards floating above. Same section structure as light mode. Cyan and mint accent colors provide visual anchors. Professional, publication-quality output — looks like a Figma design system doc in dark mode.
```

---

### Prompt 1: Dashboard

**☀️ Light Mode**

```
Product: Rise Sleep Tracker - a mobile app that helps users track sleep, manage sleep debt, and optimize energy levels through circadian rhythm insights.

Screen: Dashboard (Home Screen)
Purpose: Show sleep debt, last night's summary, energy prediction, and quick actions. Primary screen users see daily.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution - modern wellness aesthetic with subtle depth, soft shadows, rounded corners (16px), calm pastel colors, professional yet approachable.

Layout (Mobile, 375x812px):
- Top: Transparent app bar with personalized greeting "Good Morning, [Name]" in Lora 24px SemiBold, settings icon top-right
- Hero Card: Large sleep debt card showing circular gauge with debt amount "-1h 30m" in Lora 36px Bold, motivational text "2 good nights to zero debt" below gauge
- Summary Card: Last night's sleep showing date, duration "7h 30m", quality badge (green "Good"), mini area chart with sleep stages
- Energy Card: 24-hour energy prediction curve chart with peak times annotated
- Quick Actions: 2x2 grid of action buttons (Log Sleep, Smart Alarm, Sounds, Insights)
- Daily Insight Card: Educational tip with lightbulb icon and "Learn more" link
- Bottom: Navigation bar with 5 items (Dashboard active in cyan)

Colors:
- Primary: #0891B2 (cyan blue)
- Secondary: #22D3EE (bright cyan)
- Accent: #059669 (green)
- Background: #FAFBFC (off-white)
- Surface: #FFFFFF (white cards)
- Text: #0F172A (dark slate)

Typography:
- Headings: Lora (serif) - 24px SemiBold for card titles
- Body: Raleway (sans-serif) - 16px Regular for content, 14px for metadata
- Numbers: Lora 36px Bold for sleep debt, 28px SemiBold for duration

Interactive Elements:
- Cards have subtle elevation (2dp), increase to 4dp on tap
- Tap sleep debt card → navigate to detailed debt screen
- Tap last night summary → edit sleep entry
- Quick action buttons with icons, 48dp height
- Pull-to-refresh with rotating moon icon

Accessibility:
- All text meets WCAG AA contrast (4.5:1 minimum)
- Touch targets 48x48dp minimum
- Focus indicators on all interactive elements
- Semantic labels for screen readers

Generate: iOS mobile app design, light mode, professional wellness aesthetic, calm and trustworthy feeling.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Dashboard (Home Screen) - DARK MODE
Purpose: Same as light mode dashboard, but optimized for night viewing with proper dark theme.

Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution Dark Theme - deep backgrounds (#0F172A), elevated surfaces (#1E293B), bright accent colors for visibility, soft shadows, reduced brightness for night use.

Layout: (Same as light mode dashboard - see Prompt 1)
- Personalized greeting, sleep debt gauge, last night summary, energy chart, quick actions, daily insight
- Mobile 375x812px

Colors (Dark Mode Palette):
- Background: #0F172A (deep slate)
- Surface: #1E293B (lighter slate for cards)
- Surface Variant: #334155 (hover/secondary)
- Primary: #22D3EE (bright cyan - more visible on dark)
- Secondary: #60A5FA (soft blue)
- Accent: #34D399 (mint green - lighter for contrast)
- CTA: #FB923C (coral orange)
- Text Primary: #F8FAFC (near white)
- Text Secondary: #CBD5E1 (muted)
- Text Tertiary: #64748B (darker muted)
- Borders: #334155
- Success: #34D399
- Warning: #FBBF24
- Error: #F87171

Typography: (Same as light mode)
- Headings: Lora
- Body: Raleway
- Sizes identical to light mode

Shadows & Depth:
- Cards: Subtle elevation with soft glow
- Card shadow: 0px 2px 8px rgba(0, 0, 0, 0.4)
- Borders: 1px solid #334155 (more visible than pure shadow)

Interactive Elements:
- Card tap: Surface color brightens (#1E293B → #334155)
- Buttons: Bright colors stand out (cyan #22D3EE on dark background)
- Charts: Brighter colors for visibility, grid lines in #334155

Specific Dark Adaptations:
- Sleep debt gauge: Brighter arc colors
- Bar charts: Saturated colors (more vivid)
- Icons: Lighter (#F8FAFC or accent colors)
- Disabled states: #475569 (darker, less visible)

Accessibility (Dark Mode):
- Text Primary contrast: 13.5:1 (AAA)
- Primary color contrast: 5.2:1 (AA)
- Reduced blue light for bedtime viewing
- No pure black (#000) - reduces eye strain

Generate: iOS mobile app dashboard in dark mode, professional wellness aesthetic, optimized for night viewing, high contrast for readability, calming deep blues and cyans.
```

---

### Prompt 2: Sleep Log — Manual Entry

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app for iOS/Android.

Screen: Sleep Log (Manual Entry)
Purpose: Allow users to manually input their sleep data - bedtime, wake time, optional quality rating and notes.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution with wellness focus - minimal, clean forms with soft borders, rounded inputs (12px), ample white space, calming color scheme.

Layout (Mobile, 375x812px):
- Top: App bar with back arrow left, "Log Sleep" title centered in Lora 20px SemiBold
- Form (scrollable):
  1. Date Picker Card: "When did you sleep?" label, calendar icon + "Dec 15" button (tap opens calendar modal)
  2. Bedtime Card: "Bedtime" label, moon icon + "10:30 PM" button (tap opens time picker)
  3. Wake Time Card: "Wake up time" label, sun icon + "6:00 AM" button (tap opens time picker)
  4. Calculated Duration Display: "Total Sleep" label, large "7h 30m" in Lora 32px Bold, colored based on goal (green if good, orange if short)
  5. Optional Quality Picker: "How did you sleep?" label, 5-star rating (tap to select)
  6. Optional Notes: "Add notes" label, multi-line text area with placeholder "e.g., woke up once at 3 AM"
- Bottom: Fixed "Save Sleep Entry" button (primary cyan, 48dp height)
- Navigation: No bottom nav (modal form — launched as full-screen sheet over Dashboard or History)

Colors:
- Primary: #0891B2 (buttons, icons)
- Background: #FAFBFC
- Surface: #FFFFFF (cards)
- Input Border: #E2E8F0
- Input Focus: #0891B2 (2px border)
- Text: #0F172A (labels), #475569 (values)

Typography:
- Labels: Raleway 14px Medium
- Values: Raleway 16px SemiBold
- Duration: Lora 32px Bold
- Placeholder: Raleway 16px Regular (#94A3B8)

Interactive Elements:
- Input cards: 1px border, tap increases to 2px cyan border + shadow
- Time/Date pickers: Modal bottom sheet with native iOS/Android pickers
- Star rating: Tap to select, filled stars in #F59E0B (amber)
- Save button: Disabled (gray) until required fields filled, enabled (cyan) when valid

Validation:
- Show warning if sleep < 4h or > 16h
- Prevent wake time before bedtime (handle midnight crossover)
- Required: Date, bedtime, wake time
- Optional: Quality, notes

Accessibility:
- Labels associated with inputs
- Error messages announced to screen readers
- 48dp touch targets for all buttons/icons
- Keyboard navigation supported

Generate: Mobile app form screen, light mode, clean and minimal wellness design, easy input flow.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep Log (Manual Entry) — DARK MODE
Purpose: Same function as light mode sleep log — manually enter bedtime, wake time, quality, notes. Optimized for night-time use.

Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution Dark — deep backgrounds reduce eye strain during bedtime use. 

Layout: Same as Prompt 2 (light mode) — date picker card, bedtime, wake time, calculated duration, quality stars, notes, save button.

Navigation: No bottom nav (modal form — launched as full-screen sheet over Dashboard or History)

Colors (Dark Mode):
- Background: #0F172A (deep slate, not pure black)
- Surface (cards): #1E293B (slightly lighter for elevation)
- Input backgrounds: #1E293B, border: #334155, focus border: #22D3EE (2px + glow ring)
- Primary (button, icons, focus): #22D3EE (brighter cyan visible on dark)
- Text Primary: #F8FAFC (near white)
- Text Secondary: #CBD5E1 (muted)
- Placeholder: #64748B
- Duration number: Context-color (green #34D399 at goal, orange #FBBF24 below goal)
- Stars: #FBBF24 (amber, brighter for dark)
- Save button: #22D3EE background, #0F172A text (dark text on bright)
- Separator between cards: #334155
- Error states: #F87171 background tint, #F87171 border

Specific Dark Adaptations:
- Input cards have 1px #334155 border (more visible than shadow alone on dark)
- Time pickers: Dark bottom sheet with #1E293B background
- Moon/sun icons: #CBD5E1 (lighter icons on dark)
- Calculator duration: Larger bright number for quick nighttime reading

Shadows:
- Cards: 0px 2px 8px rgba(0, 0, 0, 0.4) — more opaque shadows
- Focus ring: 0 0 0 4px #22D3EE30 (cyan with 30% opacity)

Accessibility (Dark):
- Text Primary contrast: 13.5:1 (AAA) ✅
- Primary on Background: 5.2:1 (AA) ✅
- Reduce blue light: Deep slate vs. pure black

Generate: Mobile sleep log input screen, dark mode, optimized for night use, deep slate palette, bright cyan accents, calm and low-brightness form, iOS mobile.
```

---

### Prompt 3: Sleep History — List View

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep History
Purpose: Display past sleep entries in chronological list with weekly statistics summary.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution - organized list with clear visual hierarchy, subtle dividers, color-coded debt badges, minimal but informative.

Layout (Mobile, 375x812px):
- Top: "Sleep History" title in Lora 24px SemiBold
- Filter Bar: Dropdown "Week ▾" (shows Last 7 days/30 days/All), search icon right
- Weekly Stats Card: 
  - "This Week" title
  - Average sleep: "7h 45m/night" in Lora 20px SemiBold
  - Total: "54h 15m" subtitle
  - 7-day bar chart (vertical bars, one per day, height = hours slept, 8h target line dashed)
- List Section: "Recent Entries" label in Raleway 12px SemiBold uppercase
- Sleep Entry Tiles (repeating):
  - Left: Moon icon (32x32px) in cyan
  - Center: 
    - Date "Dec 15 (Yesterday)" in Lora 16px Medium
    - Duration "7h 30m" in Raleway 14px Regular
  - Right: 
    - Debt badge: pill shape, colored background (green "+15m", orange "-30m", red "-1h 30m")
    - Chevron arrow
  - Height: 72px, padding 16px
  - Separator: 1px light gray between items
- Bottom: "Load More" button if >20 entries
- Navigation: Bottom nav bar (History tab active)

Colors:
- Background: #FAFBFC
- Surface (cards): #FFFFFF
- Primary: #0891B2 (icons)
- Separators: #E2E8F0
- Debt Badges:
  - Small debt/surplus: #10B98120 background, #059669 text
  - Medium debt: #F59E0B20 background, #F59E0B text
  - High debt: #EF444420 background, #EF4444 text
- Text: #0F172A (dates), #475569 (durations)

Typography:
- Weekly stats: Lora 20px SemiBold (average), 14px Regular (total)
- Dates: Lora 16px Medium
- Durations: Raleway 14px Regular
- Badges: Raleway 12px SemiBold

Interactive Elements:
- Tap entry tile: Navigate to detail/edit screen
- Swipe left on tile: Reveal delete button (red)
- Filter dropdown: Shows options in bottom sheet
- Bar chart: Tap day to see details
- Pull-to-refresh to update data

Charts:
- Bar chart: 7 vertical bars, width 32px, gap 8px, colors based on goal (green ≥8h, orange 6-8h, red <6h)
- Target line: Dashed horizontal at 8h mark

Accessibility:
- List items have semantic labels: "December 15, slept 7 hours 30 minutes, 30 minutes debt"
- Swipe actions have alternate tap method (long press menu)
- Color not sole indicator (icons + text with badges)

Generate: Mobile app list screen, light mode, clean data visualization, wellness color scheme.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep History (List View) — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.
Purpose: Browse past sleep entries at night.

Layout: Same as Prompt 3 (light mode) — filter bar, weekly stats card with bar chart, sleep entry tiles, load more button.

Bottom Navigation (Dark):
  - Active: History tab #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
- Background: #0F172A
- Surface (header card, entry tiles): #1E293B
- Surface Variant (hover/pressed): #334155
- Primary: #22D3EE (icons, filter active chip)
- Text Primary: #F8FAFC (dates)
- Text Secondary: #CBD5E1 (durations, subtexts)
- Tile separator: #334155
- Chevron icon: #64748B

Debt Badges (Dark adapted — slightly brighter backgrounds):
- Small debt/surplus: background #10B98115, text #34D399
- Medium debt: background #FBBF2415, text #FBBF24
- High debt: background #F8717115, text #F87171

Bar Chart (Dark):
- Good bars (≥8h): #34D399
- Okay bars (6–8h): #FBBF24
- Poor bars (<6h): #F87171
- Grid lines: #334155
- Target line: #34D399 dashed
- Bar labels: #CBD5E1

Filter dropdown: #1E293B background, #22D3EE active border
Search icon: #CBD5E1

Shadows: 0px 2px 8px rgba(0,0,0,0.5) on cards

Generate: Mobile sleep history list, dark mode, deep slate background with bright accent badges, clean data display optimized for OLED.
```

---

### Prompt 4: Onboarding — Welcome

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app onboarding.

Screen: Welcome / Onboarding Screen 1 of 3
Purpose: First impression, explain value proposition, encourage user to continue.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution with friendly illustration - welcoming, approachable, minimal text, focus on visual communication.

Layout (Mobile, 375x812px):
- Top Right: "Skip" text button in Raleway 14px (#64748B)
- Hero Section (60% of screen):
  - Large illustration: Person sleeping peacefully in bed, moon and stars in background
  - Illustration style: Soft, rounded shapes, 2-3 colors (cyan #22D3EE, green #34D399, white)
  - Minimalist line art with subtle gradients
- Content Section (40%):
  - Title: "Welcome to Rise" in Lora 32px Bold (#0F172A)
  - Subtitle: "Track your sleep, pay off sleep debt, feel amazing" in Raleway 16px (#475569)
  - CTA Button: "Get Started" - full width, 48dp height, cyan background #0891B2, white text Raleway 16px SemiBold
  - Pagination Dots: 3 dots, first filled cyan, others outlined, below button
- Spacing: 24px padding sides, 16px between elements

Colors:
- Background: #FAFBFC (light gradient from top #FFFFFF to #FAFBFC)
- Illustration: #22D3EE (cyan), #34D399 (green), #F8FAFC (highlights)
- Text: #0F172A (title), #475569 (subtitle)
- CTA: #0891B2 (button), #FFFFFF (text)
- Dots: #0891B2 (active), #E2E8F0 (inactive)

Typography:
- Title: Lora 32px Bold
- Subtitle: Raleway 16px Regular, line-height 1.5
- Button: Raleway 16px SemiBold
- Skip: Raleway 14px Medium

Interactive Elements:
- "Get Started" button: Tap navigates to Screen 2
- "Skip" button: Tap goes directly to app (skips onboarding)
- Swipe left: Also goes to next screen
- Pagination dots: Tap to jump to specific screen (1, 2, or 3)

Illustration Details:
- Central figure: Person lying in bed, eyes closed, peaceful expression
- Background: Crescent moon, 3-4 stars, minimal clouds
- Color palette: Predominantly cyan and green on white/light background
- Style: Friendly, not medical - approachable and inviting
- No complex details - simple shapes, smooth curves

Animation (for implementation):
- Illustration fades in (600ms)
- Title slides up (400ms, 200ms delay)
- Subtitle slides up (400ms, 400ms delay)
- Button fades in (400ms, 600ms delay)

Accessibility:
- Skip button 48x48dp touch target (though visually smaller)
- High contrast text
- Button has clear label for screen readers

Generate: Mobile app onboarding welcome screen, light mode, friendly illustration style, modern wellness aesthetic, inviting and calm.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Onboarding Screen 1 — Welcome — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.
Purpose: First impression in dark mode for users who have system dark mode enabled.

Layout: Same as Prompt 7 (light mode) — skip button, illustration hero, title, subtitle, CTA, pagination dots.

Colors (Dark Mode):
- Background: #0F172A (or subtle gradient #0F172A → #1E293B top-to-bottom)
- Illustration: Same illustration but on dark bg — adapt colors to #22D3EE (cyan), #34D399 (green), #1E293B (fill areas)
- "Skip" text: #64748B
- Title: #F8FAFC Lora 32px Bold
- Subtitle: #CBD5E1 Raleway 16px
- CTA button: #22D3EE bg, #0F172A text, Raleway 16px SemiBold
- Inactive dots: #334155 outlined
- Active dot: #22D3EE solid

Background detail:
- Subtle gradient from dark slate at top to slightly lighter #1E293B at bottom (bottom third)
- Moon/stars illustration luminous on dark background — glowing effect via subtle light ring around moon

Generate: Mobile onboarding welcome screen, dark mode, luminous moon illustration on deep slate background, OLED-friendly, calm and immersive night sky feel.
```

---

### Prompt 5: Onboarding — Sleep Goal Setup

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app onboarding flow.

Screen: Onboarding Screen 2 of 3 — Sleep Goal Setup
Purpose: Let users set their ideal sleep duration before using the app. Personalization step that sets the baseline for sleep debt tracking.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — clean, minimal onboarding card with large interactive slider, calming blue palette, generous white space.

Layout (Mobile, 375x812px):
- Top Left: Back arrow button (48dp target)
- Top Right: "Skip" text button in Raleway 14px (#64748B)
- Progress: 3-dot pagination (second dot active cyan)
- Icon: Large moon/bed illustration (80x80px, cyan #22D3EE)
- Title: "What's your sleep goal?" in Lora 28px Bold (#0F172A), centered
- Subtitle: "We'll track your sleep debt based on this target" in Raleway 16px (#475569), centered, line-height 1.5
- Slider Section (Card with 16px border-radius):
  - Current value: Large "8 hours" in Lora 48px Bold (#0891B2), centered
  - Sub-label: "per night" in Raleway 14px (#475569)
  - Custom horizontal slider (range 6–10h, step 0.5h), thumb in cyan #0891B2, track filled cyan, unfilled #E2E8F0
  - Min label "6h" left, Max label "10h" right in Raleway 12px (#94A3B8)
- Helper Text Row:
  - "👋 Most adults need 7–9 hours" in Raleway 14px (#475569), centered
- Age Recommendation Block (optional subtle card):
  - "Based on adult guidelines" in Raleway 12px (#94A3B8)
- CTA Button: "Set My Goal" — full width 48dp, cyan #0891B2, white Raleway 16px SemiBold, border-radius 12px
- Secondary: "I'll set this later" text button below

Colors:
- Background: #FAFBFC
- Surface (slider card): #FFFFFF with 1px border #E2E8F0, shadow 0 2px 8px rgba(0,0,0,0.06)
- Primary (slider, button): #0891B2
- Text: #0F172A (title), #475569 (subtitle), #94A3B8 (helper)
- Dots: #0891B2 (active), #E2E8F0 (inactive)

Typography:
- Title: Lora 28px Bold
- Sleep value: Lora 48px Bold in primary color
- Body: Raleway 16px Regular
- Button: Raleway 16px SemiBold

Interactive Elements:
- Slider drag: Updates the large hour number live with haptic feedback
- "Set My Goal": Saves goal, navigates to Screen 3
- Text sizes update smoothly as slider moves

Accessibility:
- Slider has semantic label: "Sleep goal: 8 hours per night"
- All touch targets 48dp minimum. High contrast text.

Generate: Mobile onboarding screen, light mode, clean wellness design, personalization step with interactive slider, calm blue palette.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Onboarding Screen 2 — Sleep Goal Setup — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 9 (light mode) — back arrow, progress dots, icon, title, slider card, helper text, CTA.

Colors (Dark Mode):
- Background: #0F172A
- Slider card surface: #1E293B, border: #334155
- Moon icon: #22D3EE
- Title: #F8FAFC, Subtitle: #CBD5E1
- Sleep value (large number): #22D3EE (bright cyan highlight)
- "per night" label: #94A3B8
- Slider thumb: #22D3EE, filled track: #22D3EE, unfilled: #334155
- Range labels "6h"/"10h": #64748B
- Helper text: #94A3B8
- CTA button: #22D3EE bg, #0F172A text
- Secondary link: #64748B
- Progress dots: #22D3EE (active), #334155 (inactive)

Generate: Mobile sleep goal setup onboarding, dark mode, interactive slider card on deep slate, bright cyan number display, OLED-friendly.
```

---

### Prompt 6: Onboarding — Notifications

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app onboarding flow.

Screen: Onboarding Screen 3 of 3 — Enable Notifications
Purpose: Request notification permissions by showing users the value they'll get from bedtime reminders and smart alarms. Final onboarding step before the main app.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — benefits-focused layout, friendly icon, benefit list with checkmarks, calm and persuasive.

Layout (Mobile, 375x812px):
- Top Left: Back arrow (48dp)
- Progress: 3-dot pagination (third dot active cyan)
- Illustration: Bell/notification icon with sleep moon and stars (80x80px) in cyan and green
- Title: "Never miss your bedtime" in Lora 28px Bold (#0F172A), centered
- Subtitle: "Smart notifications help you build healthy sleep habits" in Raleway 16px (#475569), centered
- Benefits List (Card, 16px radius, 16px padding):
  - ✅ "Gentle bedtime reminders" — Raleway 16px Medium #0F172A, check icon #059669
  - ✅ "Smart wake-up alarms" — with sub-text "Wake during light sleep stage" Raleway 13px #64748B
  - ✅ "Daily sleep insights" — with sub-text "Morning summary of your night"
  - ✅ "Sleep debt alerts" — with sub-text "Know when you need to recover"
  - Each benefit row is 56dp height, with 24px left icon, 8px gap, text column
- CTA: "Enable Notifications" — full width 48dp, cyan #0891B2, white text Raleway 16px SemiBold, border-radius 12px
- Secondary: "Maybe Later" — text button, Raleway 14px #64748B, below CTA, 40dp height
- Bottom: Note in Raleway 12px #94A3B8 "You can change this anytime in Settings"

Colors:
- Background: #FAFBFC
- Benefits card: #FFFFFF, 1px border #E2E8F0
- Check icons: #059669 (green)
- Primary (button): #0891B2
- Text: #0F172A, #475569, #94A3B8

Typography:
- Title: Lora 28px Bold
- Benefit labels: Raleway 16px Medium
- Benefit subtexts: Raleway 13px Regular
- CTA: Raleway 16px SemiBold

Interactive Elements:
- "Enable Notifications" taps → system permission dialog → opens main app
- "Maybe Later" → goes to main app without permissions

Accessibility:
- Each benefit has semantic label. Button text clearly describes action.

Generate: Mobile onboarding screen, light mode, permission consent UI with benefits list, calming wellness style, trust-building.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Onboarding Screen 3 — Notifications Permission — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 11 (light mode) — illustration, title, benefits card with checkmarks, CTA, "maybe later", footer note.

Colors (Dark Mode):
- Background: #0F172A
- Benefits card: #1E293B, border: #334155
- Bell illustration: #22D3EE fill, #34D399 accent
- Title: #F8FAFC, Subtitle: #CBD5E1
- Check icons: #34D399 (mint green, bright on dark)
- Benefit titles: #F8FAFC, Benefit subtexts: #94A3B8
- CTA button: #22D3EE bg, #0F172A text
- "Maybe Later" link: #64748B
- Footer note: #475569

Generate: Mobile notification permission onboarding, dark mode, benefits list on deep slate, trust-building dark design with green checkmarks.
```

---

### Prompt 7: Login

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app — authentication.

Screen: Login / Sign In
Purpose: Returning users log in with email/password or via social auth. Clean, low-friction sign-in experience.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — minimal form layout, generous spacing, brand identity at top, professional wellness aesthetic.

Layout (Mobile, 375x812px):
- Top: Centered app logo — moon icon (48x48px) in cyan #0891B2 + wordmark "Rise" in Lora 28px Bold (#0F172A), 48px from top
- Tagline: "Track sleep. Reclaim energy." in Raleway 14px Regular (#64748B), centered below logo
- Divider: 32px space
- Form Card (no border, just surface white #FFFFFF, 16px radius, 24px padding):
  - Title: "Welcome back" in Lora 24px SemiBold (#0F172A)
  - Email input field: Label "Email address" Raleway 14px, input 48dp height, 12px radius, 1px border #E2E8F0, focus state 2px #0891B2 border, leading email icon #94A3B8
  - Password input field: Label "Password" Raleway 14px, trailing eye icon to show/hide, same style
  - "Forgot password?" right-aligned text button in Raleway 14px #0891B2, below password
  - Sign In button: Full width, 48dp, cyan #0891B2, white "Sign In" Raleway 16px SemiBold, border-radius 12px, 16px top margin
- OR Divider: Horizontal line + "or continue with" in Raleway 12px #94A3B8
- Social Auth Row (centered):
  - Google button: White card 48dp height, Google logo + "Continue with Google" Raleway 14px Medium #0F172A, 1px border #E2E8F0
  - Apple button: Black card 48dp height, Apple icon + "Continue with Apple" Raleway 14px SemiBold white
- Footer: "Don't have an account? Sign up" — Raleway 14px #475569 with "Sign up" in #0891B2 (tappable link)

Colors:
- Background: #FAFBFC
- Surface: #FFFFFF
- Input border: #E2E8F0, focus: #0891B2
- Primary (CTA): #0891B2
- Google button: #FFFFFF border #E2E8F0
- Apple button: #0F172A
- Text: #0F172A (primary), #475569 (secondary)

Typography:
- Logo: Lora 28px Bold
- Title: Lora 24px SemiBold
- Labels: Raleway 14px Medium
- Input text: Raleway 16px Regular
- CTA: Raleway 16px SemiBold

Interactive Elements:
- Email/password focus: border changes to 2px cyan + ring shadow
- Error state: red border + inline error text "Incorrect email or password"
- Loading state: spinner in button, disabled
- "Forgot password" taps to password reset screen
- "Sign up" link taps to registration screen

Accessibility:
- All inputs labeled. Error messages announced to screen readers.
- Password field has "show/hide" accessible button.

Generate: Mobile app login screen, light mode, clean minimal auth form, wellness app branding, trustworthy and frictionless.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Login — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 13 (light mode) — logo, tagline, form card, social buttons, sign up link.

Colors (Dark Mode):
- Background: #0F172A
- Surface (form area): #1E293B, border: #334155
- Logo icon: #22D3EE, wordmark text: #F8FAFC
- Tagline: #94A3B8
- Field labels: #CBD5E1
- Input bg: #1E293B, border: #334155, focus: #22D3EE 2px + glow
- Input text: #F8FAFC, placeholder: #64748B
- Eye icon: #64748B
- "Forgot password?" link: #22D3EE
- Sign In button: #22D3EE bg, #0F172A text (dark text on bright button)
- OR divider text: #64748B, lines: #334155
- Google button: #1E293B bg, border #334155, text #F8FAFC, logo color
- Apple button: #F8FAFC bg, #0F172A text (reversed in dark)
- "Sign up" link: #22D3EE

Error states:
- Input border: #F87171, shadow: #F8717115
- Error text: #F87171

Generate: Mobile login screen, dark mode, clean authentication form on deep slate, bright cyan accents, eye-friendly OLED dark design.
```

---

### Prompt 8: Sign Up

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app — new user registration.

Screen: Sign Up / Create Account
Purpose: New users create an account to start tracking sleep.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — clean registration form, progress-friendly, minimal cognitive load, welcoming.

Layout (Mobile, 375x812px):
- Top Left: Back arrow (48dp)
- App logo (smaller, 32x32px moon icon + "Rise") centered
- Title: "Create your account" in Lora 24px SemiBold (#0F172A), left-aligned
- Subtitle: "Start your sleep transformation" in Raleway 14px (#475569)
- Form fields (scrollable, 16px gap between each):
  1. Full Name: Input 48dp height, leading person icon
  2. Email address: Input, leading email icon
  3. Password: Input with trailing eye icon + strength indicator (4 colored dots below)
     - Password strength bar: 4 segments, light to green as strength increases
  4. Confirm Password: Input, shows checkmark when matching
- Terms row: Checkbox (24dp) + Raleway 14px "I agree to the Terms of Service and Privacy Policy" (links highlighted #0891B2)
- Create Account button: Full width 48dp, cyan #0891B2, white Raleway 16px SemiBold
- OR divider + Social buttons (Google + Apple, same as login)
- Footer: "Already have an account? Sign in" link

Colors:
- Same as login: background #FAFBFC, surface #FFFFFF, primary #0891B2
- Password strength: #EF4444 (weak), #F59E0B (fair), #0891B2 (strong), #059669 (very strong)

Typography:
- Title: Lora 24px SemiBold
- Labels: Raleway 14px Medium
- Input: Raleway 16px Regular
- CTA: Raleway 16px SemiBold

Interactive Elements:
- Real-time password strength meter updates as user types
- Confirm password shows green checkmark when they match, red X when they don't
- Button disabled until all fields valid and checkbox checked
- Inline validation on field blur (email format, password requirements)

Accessibility:
- Checkbox has semantic label. Password requirements explained via helper text.

Generate: Mobile registration screen, light mode, clean signup form, minimal friction, wellness app aesthetic.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sign Up — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 15 (light mode) — name, email, password, confirm, terms, submit.

Colors (Dark Mode):
- Background: #0F172A
- Surface: #1E293B, border: #334155
- Labels: #CBD5E1, input text: #F8FAFC, placeholders: #64748B
- Input focus: #22D3EE border + glow
- Password strength segments (dark adapted): #334155 (empty), #F87171 (weak), #FBBF24 (fair), #22D3EE (strong), #34D399 (very strong)
- Confirm match: checkmark #34D399, mismatch: X #F87171
- Checkbox: border #334155, checked bg #22D3EE, checkmark #0F172A
- Terms text: #94A3B8, links: #22D3EE
- Create Account button: #22D3EE bg, #0F172A text
- Social buttons: Same as dark mode login (see Prompt 14)
- "Sign in" link: #22D3EE

Generate: Mobile registration screen, dark mode, clean dark form with bright cyan accents, password strength meter, OLED-friendly.
```

---

### Prompt 9: Sleep Debt Detail

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep Debt Detail
Purpose: Full-screen view of the user's cumulative sleep debt, 14-day trend, and recovery plan.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — data-rich but calm, clear visual hierarchy with large debt number, trend chart, and actionable recovery tips.

Layout (Mobile, 375x812px):
- Top: App bar with back arrow + "Sleep Debt" in Lora 22px SemiBold, no elevation
- Hero Section (Surface card, 24px radius):
  - Title: "Current Sleep Debt" Raleway 14px Medium (#475569), centered
  - Large number: "-2h 15m" in Lora 52px Bold — color based on level:
    - 0 ± 30min → #059669 (green / balanced)
    - -30min to -1h30m → #F59E0B (orange / moderate)
    - > -1h30m → #EF4444 (red / high)
  - Subtitle: "Based on your last 14 days" Raleway 13px #64748B
  - Status Badge: Pill shape "High Debt ⚠️" in red background #EF444415, text #EF4444
  - Circular donut gauge: Large (220px diameter), arc angle shows debt position on -6h to 0h to +2h scale, filled arc color matches debt level
- 14-Day Trend Chart (Card):
  - Title: "14-Day History" Lora 18px SemiBold
  - Bar chart: 14 vertical bars (one per day), bars above zero = sleep surplus (green), bars below = debt (orange/red)
  - X-axis: Day abbreviations (Mon, Tue…)
  - Zero line: Dashed horizontal line
  - Tap bar: Tooltip with exact date and hours
- Recovery Plan Card:
  - Title: "Recovery Plan" Lora 18px SemiBold
  - "To clear this debt:" label
  - 3 bullet recovery options with icons:
    • ☀️ "Sleep 8h 15m for 4 nights"
    • 🌙 "Add 1 extra hour for 2 nights"
    • 💤 "One 9.5h recovery night"
  - CTA: "Set Bedtime Reminder" button (secondary, outlined)
- Debt Education Card:
  - Collapsed toggle: "What is sleep debt?" with expand icon
  - Expanded: 3-sentence explanation in Raleway 14px #475569
- Navigation: Bottom nav bar (Dashboard tab active)

Colors:
- Background: #FAFBFC
- Surface (cards): #FFFFFF, 1px border #E2E8F0
- Debt number: Context-dependent (red/orange/green)
- Gauge: Arc matches debt color, background ring #E2E8F0
- Bars chart: Surplus #10B981, Debt small #F59E0B, Debt large #EF4444

Typography:
- Debt number: Lora 52px Bold
- Section titles: Lora 18px SemiBold
- Body: Raleway 14-16px Regular
- Recovery labels: Raleway 15px Medium

Interactive Elements:
- Chart bars: Tap for date tooltip
- Recovery options: Icons animate on load
- "Set Bedtime Reminder": Opens reminder settings sheet
- Education toggle: Smooth expand/collapse animation

Accessibility:
- Gauge announces: "Sleep debt: 2 hours 15 minutes, High level"
- Chart data available as accessible table

Generate: Mobile sleep debt detail screen, light mode, data visualization of sleep debt with donut gauge and bar chart, wellness design with color-coded severity, calm professional tone.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep Debt Detail — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 9 (light mode) — hero number + gauge, 14-day bar chart, recovery plan, education toggle.

Bottom Navigation (Dark):
  - Active: Dashboard tab #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
- Background: #0F172A
- Surface: #1E293B, border: #334155
- Debt number (high): #F87171 (lighter red for dark bg)
- Debt number (moderate): #FBBF24
- Debt number (balanced): #34D399
- Status badge (high): #F8717120 bg, #F87171 text
- Donut gauge track: #334155 (dark ring), arc: matches debt level color
- Card titles: #F8FAFC Lora (white headings)
- Body text: #CBD5E1
- Chart bars: Surplus #34D399, medium debt #FBBF24, high debt #F87171
- Chart grid/zero line: #334155
- Recovery plan icons: Full color emoji
- CTA button: Outlined #22D3EE border, #22D3EE text on dark bg
- Accordion chevron: #64748B

Generate: Mobile sleep debt detail, dark mode, deep slate background, color-coded debt visualization with donut gauge and 14-day chart, OLED-friendly dark palette.
```

---

### Prompt 10: Energy Prediction Detail

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Energy Prediction (Full Screen)
Purpose: Full-screen energy curve showing predicted energy levels across 24 hours, optimal time windows for focus, exercise, and sleep.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — large chart as hero, time-tagged annotations, minimal card layout below, calming cyan/blue gradient chart.

Layout (Mobile, 375x812px):
- App bar: Back arrow + "Your Energy Today" Lora 22px SemiBold
- Date Sub-header: "Friday, Feb 28 • Based on last night's 7h 30m" Raleway 13px #64748B
- Energy Curve Chart (Large, ~240px height):
  - X-axis: 12 AM to 12 AM (24h), labeled every 4 hours
  - Y-axis: 0–100% energy, labeled Low/Medium/High
  - Line: Smooth bezier curve in #0891B2 (Primary), 2.5px stroke
  - Fill below line: Gradient #0891B215 to transparent  
  - Current time: Vertical orange dashed line at current hour
  - Annotated peaks/valleys with labeled dots:
    • ⚡ "Peak Focus" at 10:00 AM (dot + label above)
    • 💤 "Energy Dip" at 2:30 PM (dot + label below)
    • 🏋️ "Best Workout" at 5:00 PM (dot + label above)
    • 😴 "Sleepy Zone" at 9:30 PM (dot + label below)
- Current Energy Card (large, prominent):
  - "Right Now" label Raleway 12px #64748B
  - "74% Energy" Lora 32px Bold #0891B2
  - "You're in a focus window ⚡" Raleway 14px #059669
  - Horizontal progress bar: 74% filled cyan
- Time Windows List (Cards):
  - "Best Focus Time" card: Clock icon + "9:30 AM – 11:30 AM"
  - "Recommended Workout" card: Dumbbell icon + "5:00 PM – 7:00 PM"
  - "Optimal Bedtime" card: Moon icon + "10:30 PM – 11:00 PM"
  - Each card: Icon left (32px), title Raleway 15px Medium, subtitle 13px #64748B, right: countdown "in 2h 15m" Raleway 13px #0891B2
- Footer insight: "💡 Better sleep last night = 12% more energy today" Raleway 13px italic #475569
- Navigation: Bottom nav bar (Dashboard tab active)

Colors:
- Background: #FAFBFC
- Surface: #FFFFFF, 1px border #E2E8F0
- Chart line: #0891B2, fill gradient #0891B215
- Peak annotation: #059669 for positive, #F59E0B for dips
- Current time line: #F97316 (CTA orange)
- Progress bar: #0891B2

Typography:
- Page title: Lora 22px SemiBold
- Energy %: Lora 32px Bold
- Window titles: Raleway 15px Medium
- Annotations: Raleway 11px SemiBold

Interactive Elements:
- Tap annotation dot on chart: Highlights window card below
- Tap window card: Shows detail sheet with description + tips
- Chart scrubbing: Finger drag along chart shows energy level at dragged time

Accessibility:
- Chart provides accessible summary text
- All time windows available as list for screen readers

Generate: Mobile energy prediction screen, light mode, large annotated line chart, wellness data visualization, calm professional aesthetic with cyan blue palette.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Energy Prediction Detail — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 10 (light mode) — 24h chart, current energy card, time windows list.

Bottom Navigation (Dark):
  - Active: Dashboard tab #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
- Background: #0F172A
- Surface: #1E293B, border: #334155
- Chart line: #22D3EE (brighter for dark), 2.5px
- Chart fill: gradient #22D3EE08 → transparent
- Chart grid: #334155
- Current time line: #FB923C (coral orange, dark mode CTA)
- Annotation peaks: #34D399 (positive), #FBBF24 (dips)
- Annotation labels: #CBD5E1 Raleway 11px
- Current energy %: Lora Bold #22D3EE
- Energy progress bar: #22D3EE filled, #334155 track
- Status text "you're in a focus window": #34D399
- Time window cards: #1E293B bg, border #334155
- Card icon: full color (⚡🏋️🌙)
- Countdown badge: #22D3EE
- Insight footer: Raleway italic #64748B

Generate: Mobile energy prediction screen, dark mode, 24-hour annotated energy line chart on deep slate, cyan accents, OLED-optimized low-brightness display.
```

---

### Prompt 11: Insights

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Insights (Trends + Recommendations Tabs)
Purpose: Show sleep trends over time, circadian chronotype, consistency score, and personalized sleep improvement recommendations.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — tab-based layout, data-rich but organized, charts + insight cards, professional analytics feel.

Layout (Mobile, 375x812px):
- App bar: "Insights" in Lora 24px SemiBold, no back arrow (main nav tab)
- Tabs: [Trends] [Recommendations] in Raleway 14px SemiBold, 3px active underline in #0891B2, 48dp height tab bar

=== TRENDS TAB ===
- Period Selector: Horizontal pill buttons "7D | 30D | 3M" (active pill: #0891B2 bg, white text)
- Sleep Duration Trend Card:
  - Title: "Sleep Duration" Lora 18px SemiBold
  - Average: "Avg 7h 30m ↑ from last week" Lora 20px SemiBold + Raleway 12px trend
  - Line chart: 30-day smooth line, X-axis dates, Y-axis hours (5–10h), target line dashed at 8h
  - No data points — smooth area chart with gradient fill
- Chronotype Card:
  - Icon: 🦉 (owl) 32px
  - Title: "Night Owl" Lora 20px Bold
  - Subtitle: "Your natural bedtime is 11:00 PM – 7:00 AM" Raleway 14px
  - "Optimal wake time: 7:15 AM" secondary text, Raleway 13px #64748B
- Sleep Consistency Card:
  - Title: "Consistency Score" + "78/100" large Lora 28px Bold #0891B2
  - Horizontal progress bar (78%), background #E2E8F0
  - "You're consistent 5 out of 7 nights" Raleway 14px
  - Description: "Consistent sleep schedule improves energy by up to 30%" Raleway 13px italic #64748B
- Sleep Stage Breakdown Card (if data available):
  - Pie-like bar showing REM / Deep / Light percentages
  - Color-coded: Deep #059669, REM #3B82F6, Light #22D3EE

=== RECOMMENDATIONS TAB ===
- Title: "Personalized for You" Raleway 12px SemiBold uppercase #94A3B8, 16px left
- Recommendation Cards (stacked, each ~88dp height):
  - Card 1: 🌙 "Go to bed by 10:30 PM" — high priority (cyan left border 4px)
    - Body: "This will help you pay off your sleep debt in 3 days"
    - Action chip: "Set Reminder" (outlined, 32dp height)
  - Card 2: ⏰ "Bedtime reminder at 10:00 PM" — medium priority (blue left border)
    - Action chip: "Enable"
  - Card 3: 🧘 "Try 5-min wind-down routine" — wellness tip (green left border)
    - Action chip: "Learn More"
  - Card 4: ☀️ "Get morning sunlight by 8 AM" — science tip (amber left border)
    - Both a short explanation and "Why?" chip
  - Each card: icon 36px left, title Raleway 15px Medium, 2-line body Raleway 13px #475569, action chip bottom-right
- Empty state if no recommendations: Centered illustration + "All caught up! Check back tomorrow"
- Navigation: Bottom nav bar (Insights tab active)

Colors:
- Background: #FAFBFC
- Surface: #FFFFFF, 1px border #E2E8F0
- Tabs active: #0891B2
- Chart: #0891B2 line, gradient fill
- Card priority borders: #0891B2 (high), #3B82F6 (medium), #059669 (wellness), #F59E0B (science)

Typography:
- Tab labels: Raleway 14px SemiBold
- Section titles: Lora 18-20px SemiBold
- Values: Lora 20-28px Bold
- Body: Raleway 13-14px Regular

Interactive Elements:
- Period selector: Changes chart data
- Tab switch: Cross-fade transition
- Recommendation cards: Expand on tap for full detail
- Action chips: Inline quick actions (enable reminder, etc.)

Accessibility:
- Charts provide accessible summary. Tabs keyboard-navigable.

Generate: Mobile insights analytics screen, light mode, two-tab layout with trend charts and recommendation cards, clean data visualization, wellness app design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Insights (Trends + Recommendations) — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 11 (light mode) — two tabs, trend chart, chronotype, consistency, recommendations.

Bottom Navigation (Dark):
  - Active: Insights tab #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
- Background: #0F172A
- Surface: #1E293B, border: #334155
- Primary: #22D3EE (active tab underline, chart line)
- Tab bar background: #1E293B
- Period selector active: #22D3EE bg, #0F172A text; inactive: #334155 bg, #CBD5E1 text
- Chart line: #22D3EE, fill gradient #22D3EE10 → transparent
- Chart grid: #334155
- Target line: #34D399 dashed
- Text Primary: #F8FAFC
- Text Secondary: #CBD5E1
- Trend arrow up: #34D399, down: #F87171

Chronotype card: #1E293B surface, owl emoji full color
Consistency bar: filled #22D3EE, background #334155

Recommendation cards (dark borders preserved):
- High priority left border: #22D3EE
- Medium: #60A5FA
- Wellness: #34D399
- Science: #FBBF24
- Card body: #1E293B bg, text #CBD5E1

Action chips: border #334155, text #22D3EE, hover bg #22D3EE10

Generate: Mobile insights analytics screen, dark mode, trend charts and recommendations, deep slate with bright cyan accents, OLED-friendly design.
```

---

### Prompt 12: Profile

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Profile (User Profile & Stats)
Purpose: Display user's profile, sleep statistics summary, achievements/streaks, and account management actions.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — profile header with avatar + stats, achievement badges, settings link, clean list.

Layout (Mobile, 375x812px):
- App bar: "Profile" Lora 22px SemiBold, settings gear icon top-right (48dp)
- Profile Header Card (Surface #FFFFFF, 16px radius, 24px padding):
  - Avatar: Circle 72x72px, initials or photo, cyan border 2px
  - Name: "Alex Johnson" Lora 20px SemiBold (#0F172A)
  - Email: "alex@example.com" Raleway 14px (#64748B)
  - Member since: "Member since Jan 2026" Raleway 12px (#94A3B8)
  - Edit Profile button: Outlined, 36dp height, Raleway 14px SemiBold "Edit Profile"
- Stats Row (3 equal cards in horizontal row):
  - Card 1: "147" days tracked — Lora 24px Bold + Raleway 12px label
  - Card 2: "7h 28m" avg sleep — Lora 24px Bold + Raleway 12px
  - Card 3: "23" day streak 🔥 — Lora 24px Bold + Raleway 12px
  - Cards: Rounded 12px, #FAFBFC bg, 1px border #E2E8F0
- Achievements Section:
  - Title: "Achievements" Lora 18px SemiBold
  - Horizontal scroll row of achievement badge cards:
    - Badge 1: "First Night" 🌙 — unlocked (full color)
    - Badge 2: "Week Warrior" ⚡ — unlocked (full color)
    - Badge 3: "Consistency King" 👑 — unlocked (full color)
    - Badge 4: "30 Day Champion" 🏆 — locked (grayscale + lock icon overlay)
  - Each badge: 72x72px card, icon emoji 32px, label Raleway 11px below
  - "View All" link right
- Subscription Card (if free plan):
  - Gradient background: #0891B2 to #22D3EE, 16px radius
  - Title: "Upgrade to Premium" Raleway 16px SemiBold white
  - Feature bullets: "• Unlimited history  • Advanced insights  • Smart alarm" Raleway 13px white
  - CTA: "Try Free for 7 Days" — white button, cyan text, 44dp height, 12px radius
- Sleep Goal Section:
  - "Current Goal: 8h per night" with Edit icon inline
- Navigation: Bottom nav bar (Settings tab active)

Colors:
- Background: #FAFBFC
- Surface: #FFFFFF
- Avatar border: #0891B2
- Stats cards: #FAFBFC bg
- Achievement unlocked: Full color (cyan/green/amber per badge type)
- Achievement locked: #CBD5E1 grayscale
- Premium card: gradient #0891B2 → #22D3EE

Typography:
- Name: Lora 20px SemiBold
- Stat numbers: Lora 24px Bold
- Section titles: Lora 18px SemiBold
- Labels: Raleway 12-14px

Interactive Elements:
- "Edit Profile": Opens edit screen
- Achievement badge tap: Shows badge description + progress
- Premium card CTA: Opens paywall/subscription screen
- Settings gear: Opens settings screen

Accessibility:
- Avatar has accessible label. Stats announced in full. Locked badges indicate locked state.

Generate: Mobile profile screen, light mode, personal stats with achievements, premium upsell card, wellness app clean design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Profile — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 12 (light mode) — header card (avatar, name, email), stats row, achievements, premium card, sleep goal.

Bottom Navigation (Dark):
  - Active: Settings tab #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
- Background: #0F172A
- Surface (header card): #1E293B, border: #334155
- Avatar border: #22D3EE
- Name: #F8FAFC, Email: #94A3B8, Member since: #64748B
- Edit Profile button: outlined #22D3EE border+text on dark
- Stats cards: #1E293B bg, border #334155, stat numbers #F8FAFC, labels #94A3B8
- Streak fire emoji: full color
- Achievement cards (unlocked): #1E293B bg, full color badges
- Achievement cards (locked): #1E293B bg, #334155 overlay grayscale
- Premium card: gradient #0E7490 → #0891B2 (darker cyan for dark mode), white text
- Premium CTA: #F8FAFC bg, #0891B2 text

Generate: Mobile profile screen, dark mode, personal stats and achievements on deep slate, premium upsell card, OLED-friendly dark design with cyan accents.
```

---

### Prompt 13: Settings

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Settings
Purpose: Full app settings including sleep goal, notifications, appearance/theme, data management, and account actions.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — standard iOS/Material grouped settings list, section headers, toggle switches, disclosure arrows, accessible and scannable.

Layout (Mobile, 375x812px):
- App bar: Back arrow + "Settings" Lora 22px SemiBold
- Grouped sections (scroll view):

SECTION: Account
  - Row: "Profile" — person icon cyan, "Alex Johnson" subtitle + chevron right
  - Row: "Subscription" — diamond icon, "Free Plan" subtitle + "Upgrade" cyan chip + chevron
  - Row: "Notifications" — bell icon + chevron

SECTION: Sleep Settings
  - Row: "Sleep Goal" — target icon, "8 hours / night" subtitle + chevron
  - Row: "Bedtime Reminder" — clock icon, "10:00 PM" subtitle + Toggle (ON, cyan)
  - Row: "Wake-up Alarm" — alarm icon, "6:30 AM" subtitle + Toggle (OFF, gray)
  - Row: "Smart Alarm Window" — brain icon, "30 min window" subtitle + chevron

SECTION: Appearance
  - Row: "Theme" — palette icon, "System (Auto)" subtitle + chevron — shows Light/Dark/Auto options
  - Row: "Time Format" — time icon, "12-hour" subtitle + chevron

SECTION: Data & Privacy
  - Row: "Export Data" — export icon, "Download as CSV/PDF" + chevron
  - Row: "Data Sync" — cloud icon, "Last synced: Just now" subtitle + Toggle
  - Row: "Delete All Data" — trash icon RED, "Permanently erase" subtitle, destructive action

SECTION: Support & About
  - Row: "Help Center" + chevron
  - Row: "Privacy Policy" + chevron
  - Row: "Terms of Service" + chevron
  - Row: "Version 1.0.0" — no action, gray text

FOOTER:
  - "Sign Out" — centered text button Raleway 16px #EF4444 (destructive red), 48dp
  - Spacing 24px below
- Navigation: Bottom nav bar (Settings tab active)

Row Design (each row):
  - Height: 56dp (rows with subtitle), 48dp (simple rows)
  - Padding: 16px horizontal
  - Left: Icon 24x24 in cyan #0891B2 (except destructive = red)
  - Center: Title Raleway 16px Medium #0F172A, Subtitle Raleway 13px #64748B
  - Right: Toggle / Chevron / Chip action / Version text
  - Separator: 1px #E2E8F0 (between rows in same section)
  - Section header: Raleway 12px SemiBold uppercase #94A3B8, 16px padding, 8px above

Colors:
- Background: #F1F5F9 (section background, slightly gray)
- Row surface: #FFFFFF
- Section headers: #94A3B8
- Icon: #0891B2 (regular), #EF4444 (destructive)
- Toggle ON: #0891B2, Toggle OFF: #CBD5E1
- Text: #0F172A (primary), #64748B (subtitle)

Typography:
- Section headers: Raleway 12px SemiBold uppercase
- Row titles: Raleway 16px Medium
- Row subtitles: Raleway 13px Regular
- Destructive: Raleway 16px Medium in #EF4444

Interactive Elements:
- Toggles: Animated thumb slide
- Rows with chevron: Tap to navigate to sub-screen
- "Delete All Data": Opens confirmation alert dialog
- "Sign Out": Opens confirmation dialog

Accessibility:
- Toggle rows announce current state "Bedtime Reminder, switch, on"
- Destructive actions require confirmation. All rows 48dp+ touch targets.

Generate: Mobile settings screen, light mode, grouped iOS-style list, clean section headers, toggle switches, wellness app design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Settings — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 13 (light mode) — grouped sections, Account, Sleep Settings, Appearance, Data & Privacy, Support & About, Sign Out.

Bottom Navigation (Dark):
  - Active: Settings tab #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
- Background (section bg): #0F172A
- Row surface: #1E293B
- Section headers: #64748B
- Row separator: #334155
- Icons: #22D3EE (regular), #F87171 (destructive)
- Text Title: #F8FAFC, Subtitle: #94A3B8
- Toggle ON track: #22D3EE, thumb #F8FAFC
- Toggle OFF: #334155 track, #64748B thumb
- Disclosure chevrons: #64748B
- Upgrade chip: #22D3EE bg, #0F172A text
- "Sign Out" button: #F87171 text (red, same as light but slightly lighter)
- "Delete All Data" icon: #F87171

Specific adaptations:
- Section headers more subtle (#64748B vs. #94A3B8 in light)
- Rows have slightly visible top/bottom within group (subtle #334155 separators)

Generate: Mobile settings screen, dark mode, grouped list on deep slate, cyan toggles and accents, OLED-friendly dark iOS-style settings UI.
```

---

### Prompt 14: Sleep Entry Detail

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep Entry Detail / Edit
Purpose: View the full details of a specific sleep session. Allows editing bedtime, wake time, quality, notes. Shows sleep debt contribution for that night.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — detail view with editable form, sleep stage mini-chart, contextual metric cards.

Layout (Mobile, 375x812px):
- App bar: Back arrow + "Dec 15, 2025" (date as title) in Lora 20px SemiBold, Edit icon top-right
- Hero Duration Card (prominent):
  - "Total Sleep" Raleway 14px Medium #64748B above
  - "7h 30m" Lora 48px Bold #0891B2, centered
  - "Goal: 8h 0m" gray text below, + "-30m from goal" badge in orange #F59E0B0D / text #F59E0B
  - Quality stars row: 4 filled amber stars + 1 empty
- Bedtime & Wake Row (2-column flex):
  - Left card: "🌙 Bedtime" label + "10:30 PM" Lora 22px SemiBold
  - Right card: "☀️ Wake Up" label + "6:00 AM" Lora 22px SemiBold
  - Each is a surface card, 80dp height, 12px radius, tap-to-edit underline hint
- Sleep Debt Card:
  - Title: "Debt This Night" Raleway 14px
  - Value: "-30m" Lora 24px Bold #F59E0B (orange for moderate)
  - Running total: "Total debt: -1h 30m overall" Raleway 13px #64748B
- Notes Card:
  - Icon: 📝, Title: "Notes" Raleway 14px SemiBold
  - Content: "Woke up once at 3 AM, hard to fall back asleep" Raleway 15px #475569 italic
  - "Edit" link top-right Raleway 13px #0891B2
- Context Info Card:
  - Day of week: "Monday"
  - Tag chips: "Weekday", "Work day" (if future feature)
- Delete Entry Button: "Delete Entry" at bottom — text button, Raleway 14px #EF4444, centered, with trash icon (48dp)
- Navigation: Bottom nav bar (History tab active)

Colors:
- Background: #FAFBFC
- Surface cards: #FFFFFF, 1px border #E2E8F0
- Duration: #0891B2
- Debt badge: #F59E0B20 bg, #F59E0B text
- Star rating: #F59E0B (amber)
- Delete: #EF4444

Typography:
- Duration: Lora 48px Bold
- Times: Lora 22px SemiBold
- Labels: Raleway 14px Medium
- Notes: Raleway 15px Regular italic

Interactive Elements:
- Tap Edit icon (or Edit mode): Makes duration/times/stars/notes editable inline
- Tap bedtime/wake card: Opens time picker bottom sheet
- Star tap: Rate/re-rate quality
- Delete: Confirmation dialog before deletion

Accessibility:
- Entry described to screen readers: "Monday December 15, slept 7 hours 30 minutes, quality 4 out of 5, 30 minute sleep debt"

Generate: Mobile sleep detail screen, light mode, clean view/edit layout for single sleep session, wellness design with contextual metrics.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep Entry Detail — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 14 (light mode) — duration hero card, bedtime/wake 2-col cards, debt card, notes, delete button.

Bottom Navigation (Dark):
  - Active: History tab #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
- Background: #0F172A
- Surface: #1E293B, border: #334155
- Duration number: #22D3EE (bright cyan)
- Goal subtitle: #94A3B8, debt badge: #FBBF2415 bg, #FBBF24 text
- Bedtime/Wake cards: #1E293B bg, times #F8FAFC Lora SemiBold
- Card labels: #94A3B8
- Debt card: #F8717115 bg (if high debt), #F87171 text
- Stars: #FBBF24 amber, empty: #334155
- Notes card: #1E293B bg, content: #CBD5E1 italic, "Edit" link: #22D3EE
- Delete button: #F87171 text with trash icon
- Edit icon in app bar: #22D3EE

Generate: Mobile sleep entry detail, dark mode, view/edit individual sleep session on deep slate, bright cyan accents, clean dark wellness design.
```

---

### Prompt 15: History — Calendar View

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep History — Calendar View (tab inside History screen)
Purpose: Visual calendar showing color-coded sleep quality for each day. Enables at-a-glance pattern recognition over weeks/months.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — calendar grid with color heat-map dots, monthly navigation, detail below on day tap.

Layout (Mobile, 375x812px):
- App bar: "Sleep History" Lora 22px SemiBold
- Tab bar: [List] [Calendar] — Calendar tab active with 3px cyan underline
- Month Navigation: Left arrow ← "February 2026" Lora 18px SemiBold → Right arrow, 48dp arrows
- Calendar Grid:
  - 7-column grid, Mon–Sun headers in Raleway 12px SemiBold #94A3B8 uppercase
  - Day cells: 42px × 48dp each, day number Raleway 14px Medium #0F172A
  - Color-coded dots below each day number (10px filled circle):
    - Dot color: #059669 (good, ≥ goal), #F59E0B (ok, within 1h of goal), #EF4444 (poor, >1h below), #CBD5E1 (no data)
  - Today's date: 2px cyan border around cell
  - Selected date: Cyan filled background, white day number
  - Days without data: Gray dot + lighter day number (#CBD5E1)
  - Future days: No dot, lighter text (#CBD5E1)
- Legend Row: 4 colored circles + labels "Great • Okay • Poor • No Data" in Raleway 11px
- Divider + "Selected Day Detail" section (appears when a day is tapped):
  - Date: "Monday, Feb 16" Lora 16px SemiBold
  - Duration: "7h 30m" Lora 24px Bold #0891B2
  - Debt: "-30m" badge
  - Quality: 4 stars ⭐⭐⭐⭐
  - "View Full Entry →" button (text button)
  - If no data: "No sleep logged • Tap to add" CTA button
- Monthly Summary Bar at bottom:
  - "Feb average: 7h 22m/night" Raleway 14px Medium
  - Consistency: "Logged 24 of 28 nights" Raleway 13px #64748B
- Navigation: Bottom nav bar (History tab active)

Colors:
- Background: #FAFBFC
- Calendar surface: #FFFFFF, 16px radius, 1px border #E2E8F0
- Good dot: #059669, Okay dot: #F59E0B, Poor dot: #EF4444, No data: #CBD5E1
- Today border: #0891B2
- Selected: #0891B2 bg, white text
- Tabs active: #0891B2

Typography:
- Month: Lora 18px SemiBold
- Day headers: Raleway 12px SemiBold uppercase
- Day numbers: Raleway 14px Medium
- Detail: Lora 24px Bold (duration)

Interactive Elements:
- Tap day: Shows detail below, highlights cell
- Month arrows: Animate calendar left/right (300ms slide)
- "View Full Entry": Navigates to Sleep Entry Detail screen
- "Tap to add": Opens Sleep Log with that date pre-filled

Accessibility:
- Each day cell has accessible label: "February 16, slept 7 hours 30 minutes, good sleep"
- Days without data: "February 17, no sleep logged"

Generate: Mobile calendar view screen, light mode, color-coded sleep calendar heatmap grid, day detail panel below, clean wellness design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Sleep History Calendar View — DARK MODE
Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.

Layout: Same as Prompt 15 (light mode) — month nav, 7-col grid, color dots, day detail panel, monthly summary.

Bottom Navigation (Dark):
  - Active: History tab #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
- Background: #0F172A
- Calendar surface: #1E293B, border: #334155
- Day header text: #64748B
- Day number: #F8FAFC (current month), #475569 (dimmed for other months/no data)
- Today cell: border 2px #22D3EE
- Selected cell: #22D3EE background, #0F172A text
- Color dots: #34D399 (good), #FBBF24 (okay), #F87171 (poor), #475569 (no data)
- Month navigation arrows: #CBD5E1, active #22D3EE
- Month title: #F8FAFC Lora SemiBold
- Detail panel: #1E293B surface, border top #334155
- Detail duration: #22D3EE Lora Bold
- Debt badge: #FBBF2415 / #FBBF24
- "View Full Entry" link: #22D3EE
- "Tap to add" CTA button: outlined #22D3EE
- Monthly summary: #CBD5E1 text

Legend: dots same colors as above, label text: #94A3B8

Generate: Mobile calendar heatmap screen, dark mode, sleep history with color-coded dots on deep slate, selected day detail panel, OLED-friendly design.
```

---

### Prompt 16: Empty State

**☀️ Light Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Empty State — Dashboard (No Sleep Data Yet)
Purpose: The very first dashboard view before any sleep has been logged. Should motivate the user to start without overwhelming them.

Design System: Rise UI v1.0 — see Prompt 0A for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution — welcoming empty state with friendly illustration, clear hierarchy, single primary CTA, no clutter.

Layout (Mobile, 375x812px):
- App bar: Greeting "Good Morning, Alex 👋" Lora 22px SemiBold, settings icon right
- Welcome Card (prominent, 24px radius, subtle cyan-tinted gradient #F0FDFE → #FFFFFF):
  - Title: "Let's get started!" Lora 24px Bold #0F172A
  - Subtitle: "Log your first night to see your sleep debt and energy forecast" Raleway 15px #475569, line-height 1.5
  - Illustration: Cozy bed scene with moon, stars, soft editorial art style. Cyan/green 2-color palette. 160x120px
  - CTA: "Log Last Night's Sleep" full width, 48dp, cyan #0891B2, white Raleway 16px SemiBold, border-radius 12px
  - Secondary: "I'll come back tonight" text button below, Raleway 14px #64748B
- "What You'll See" Section:
  - Title: "Coming soon once you log sleep" Raleway 12px SemiBold uppercase #94A3B8, 16px
  - 3 Preview Feature Cards (skeleton-style, semi-transparent):
    - Card 1: 📊 "Sleep Debt" — "Track your cumulative deficit" — grayed/dimmed
    - Card 2: ⚡ "Energy Forecast" — "See your energy peaks for today" — grayed
    - Card 3: 💡 "Smart Tips" — "Personalized sleep advice" — grayed
    - Each: surface card 80dp height, icon 32px, title Raleway 14px Medium #CBD5E1, body 13px #CBD5E1
- "Why Sleep Tracking?" Info Block:
  - 3 horizontal micro stats: "73% better energy" | "2x more productive" | "Less illness" — Raleway 13px, icon + text each
- Bottom Navigation: Dashboard (active) | History | Insights | Library | Settings

Colors:
- Background: #FAFBFC
- Welcome card: Gradient tint #F0FDFE to #FFFFFF, border #BAE6FD
- CTA: #0891B2
- Preview cards: #FAFBFC bg, #CBD5E1 text (intentionally muted)
- Stats: #0891B2 icons, #475569 text

Typography:
- Welcome title: Lora 24px Bold
- Body: Raleway 15px Regular
- Section headers: Raleway 12px SemiBold uppercase
- Preview card text: Raleway 13-14px (muted)

Interactive Elements:
- "Log Last Night's Sleep": Opens sleep log screen with yesterday pre-filled
- "I'll come back tonight": Dismisses welcome card, shows empty shell
- Preview cards are non-interactive (dimmed) until data exists

Accessibility:
- Preview cards marked aria-disabled. CTA has clear purpose label.

Generate: Mobile empty state screen, light mode, welcoming first-time user experience, single clear CTA, illustrations, wellness app design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker mobile app.

Screen: Empty State — Dashboard (No Sleep Data Yet) — DARK MODE
Purpose: The very first dashboard view in dark mode before any sleep has been logged. Should motivate the user to start without overwhelming them. Same structure as Prompt 31 (light mode), dark token set.

Design System: Rise UI v1.0 (Dark Mode) — see Prompt 0B for complete color tokens, typography, and component reference.
Visual Style: Soft UI Evolution Dark Mode — welcoming empty state on deep slate, friendly illustration in muted cyan/mint tones, clear hierarchy, single primary CTA, no clutter.

Layout (Mobile, 375x812px):
- App bar: Greeting "Good Morning, Alex 👋" Lora 22px SemiBold #F8FAFC, settings icon right (#64748B)
- Welcome Card (prominent, 24px radius, subtle cyan-tinted surface #1E293B, border #22D3EE30):
  - Title: "Let's get started!" Lora 24px Bold #F8FAFC
  - Subtitle: "Log your first night to see your sleep debt and energy forecast" Raleway 15px #94A3B8, line-height 1.5
  - Illustration: Cozy bed scene with moon, stars, soft editorial art style. Cyan/mint 2-color palette on dark. 160x120px — stroke #475569, fill highlights #22D3EE20 + #34D39920
  - CTA: "Log Last Night's Sleep" full width, 48dp, background #22D3EE, text #0F172A, Raleway 16px SemiBold, border-radius 12px
  - Secondary: "I'll come back tonight" text button below, Raleway 14px #64748B
- "What You'll See" Section:
  - Title: "Coming soon once you log sleep" Raleway 12px SemiBold uppercase #475569, 16px letter-spacing
  - 3 Preview Feature Cards (skeleton-style, semi-transparent on dark):
    - Card 1: 📊 "Sleep Debt" — "Track your cumulative deficit" — muted/dimmed
    - Card 2: ⚡ "Energy Forecast" — "See your energy peaks for today" — muted
    - Card 3: 💡 "Smart Tips" — "Personalized sleep advice" — muted
    - Each: surface card #1E293B, 80dp height, icon 32px (#334155), title Raleway 14px Medium #334155, body 13px #334155
- "Why Sleep Tracking?" Info Block:
  - 3 horizontal micro stats: "73% better energy" | "2x more productive" | "Less illness" — Raleway 13px, icon + text each
- Bottom Navigation: Dashboard (active, #22D3EE) | History | Insights | Library | Settings — nav bar #1E293B, border-top #334155

Colors (Dark Mode):
- Background: #0F172A
- App bar: transparent over #0F172A
- Welcome card: #1E293B bg, border #22D3EE30
- Welcome title: #F8FAFC
- Subtitle: #94A3B8
- Illustration stroke: #475569, fill tints: #22D3EE20, #34D39920
- CTA button bg: #22D3EE
- CTA button text: #0F172A
- Secondary link: #64748B
- Section label: #475569
- Preview cards: #1E293B bg, icon #334155, text #334155 (intentionally muted)
- Stats icons: #22D3EE, stats text: #94A3B8
- Bottom nav bar: #1E293B, active indicator #22D3EE, inactive #475569

Typography:
- Greeting / Welcome title: Lora 22–24px Bold
- Body / Subtitle: Raleway 15px Regular
- Section headers: Raleway 12px SemiBold uppercase
- Preview card text: Raleway 13–14px (muted)
- Secondary link: Raleway 14px Regular

Interactive Elements:
- "Log Last Night's Sleep": Opens sleep log screen with yesterday pre-filled
- "I'll come back tonight": Dismisses welcome card, shows empty shell
- Preview cards are non-interactive (dimmed) until data exists

Accessibility:
- Preview cards marked aria-disabled. CTA has clear purpose label. Contrast meets WCAG AA on dark background.

Generate: Mobile empty state screen, DARK MODE, welcoming first-time user experience, single clear CTA, moon + bed illustration in muted cyan, deep slate background, wellness app dark design.
```

---

### Prompt 17: Library

**☀️ Light Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Library — Content Hub
Purpose: Central destination for sleep education content, guided sounds, habits, and science articles. Users browse curated sleep content to build better habits and understand their sleep science. This is the 4th tab in the global bottom nav.

Visual Style: Soft UI Evolution — Light Mode. White card surfaces on off-white #FAFBFC background. Rounded card corners (16px), soft shadows (0px 1px 3px rgba(0,0,0,0.06)). Editorial feel — like a premium wellness magazine inside an app. Content-forward layout with rich thumbnails and clear type hierarchy.

Layout (Mobile, 375x812px):

TOP BAR:
  - App bar: background #FFFFFF, 1px border-bottom #E2E8F0
  - Title: "Library" — Lora 22px SemiBold, color #0F172A, left-aligned with 16px padding
  - Right icon: search icon (magnifying glass) — #475569, 24px, 44px tap target

SEARCH BAR (sticky below top bar):
  - Full-width input: 16px horizontal margin, 44px height, 12px radius
  - Background: #F1F5F9, no border
  - Placeholder: "Search articles, sounds, guides…" — Raleway 14px Regular, #94A3B8
  - Left icon: search #94A3B8
  - Right icon: microphone #CBD5E1

CATEGORY CHIPS ROW (horizontal scroll, no scrollbar):
  - 16px left padding, 12px gap between chips
  - Chips: "All" (active) | "Science" | "Habits" | "Sounds" | "Mindfulness" | "Circadian"
  - Active chip: background #0891B2, text #FFFFFF, Raleway 13px SemiBold, 28px height, 12px radius, 12px horizontal padding
  - Inactive chip: background #F1F5F9, text #475569, same size

SECTION — "Recommended for You":
  - Section header row: "RECOMMENDED FOR YOU" label (Raleway 11px SemiBold uppercase, #94A3B8, letter-spacing 1.5px) + "See all" link (#0891B2, Raleway 13px Regular) — space between
  - Horizontal scroll row of 2 large featured cards (312x180px each, 16px gap, 16px left padding):
    Card 1: thumbnail gradient top (teal to blue) with abstract wave illustration, category tag chip "SCIENCE" in white on #0891B220 overlay, bottom section white: title "Why You Need More Sleep Than You Think" — Lora 16px SemiBold #0F172A (2-line max), meta row: "6 min read · Sleep Science" — Raleway 12px #64748B
    Card 2: thumbnail gradient (green to teal) with moon phase illustration, category tag "HABITS", title "The 10-3-2-1-0 Wind-Down Formula", meta "4 min read · Sleep Hygiene"
  - Cards: 16px radius, 1px border #E2E8F0, soft shadow 0px 2px 8px rgba(0,0,0,0.06)

SECTION — "Sleep Sounds" (Quick Access):
  - Section header: "SLEEP SOUNDS" + "Open Player" link
  - Horizontal scroll row of 4 small sound cards (84x96px, 12px gap):
    Card 1: rain cloud icon (#0891B2), name "Rain" — Raleway 12px #475569, playing indicator dot (animated) if active
    Card 2: ocean wave icon (#059669), name "Ocean"
    Card 3: forest/leaf icon (#8B5CF6), name "Forest"
    Card 4: fan/white noise icon (#F97316), name "White Noise"
    Card 5 (partially visible): binaural icon (#3B82F6), name "Binaural" — shows there's more to scroll
  - Cards: white bg, 12px radius, 1px border #E2E8F0, icon 32px, centered

SECTION — "Browse Topics":
  - Section header: "BROWSE TOPICS"
  - 2×2 grid of topic cards (full width minus 32px margins, 50% each column, 12px gap):
    Cell 1: teal gradient bg, moon icon, "Sleep Science" — Raleway 14px SemiBold #FFFFFF, "12 articles"
    Cell 2: green gradient bg, sun icon, "Circadian Rhythm" — Raleway 14px SemiBold #FFFFFF, "8 articles"
    Cell 3: purple gradient bg, habit loop icon, "Habits & Routines" — "15 articles"
    Cell 4: blue gradient bg, brain icon, "Mental Wellness" — "9 articles"
  - Cards: 80px height, 12px radius, icon 24px white

ARTICLE LIST — "Latest Articles":
  - Section header: "LATEST ARTICLES"
  - Vertical list of article rows (each 80px, 1px divider #E2E8F0):
    Row layout: thumbnail 72x64px left (12px radius, category color bg with illustration), right of thumbnail: category badge chip, title 2-line max (Raleway 14px SemiBold #0F172A), meta: "5 min read" + save icon (bookmark outline #94A3B8)
    Article 1: category "CIRCADIAN", title "The Best Time to Wake Up for Your Chronotype", meta "5 min · Today"
    Article 2: category "HABITS", title "How Evening Light Destroys Your Sleep Quality", meta "7 min · Yesterday"
    Article 3: category "SCIENCE", title "Sleep Debt Is Real — Here's How to Measure Yours", meta "4 min · 2 days ago"
    Article 4: category "MINDFULNESS", title "4-7-8 Breathing: The Fastest Wind-Down Technique", meta "3 min · 3 days ago"

Bottom Navigation:
  - Bar background: #FFFFFF, 1px border-top #E2E8F0, height 64dp
  - Active: Library tab (book icon + "Library") — #0891B2, 3px top indicator bar
  - Inactive: Dashboard | History | Insights | Settings — #94A3B8

Colors (Light Mode):
  - Background: #FAFBFC
  - App bar: #FFFFFF
  - Card surface: #FFFFFF
  - Search bar bg: #F1F5F9
  - Active chip: #0891B2
  - Category cards: teal #0891B2→#22D3EE, green #059669→#34D399, purple #7C3AED→#A78BFA, blue #1D4ED8→#3B82F6
  - Body text: #0F172A
  - Secondary text: #475569
  - Tertiary text: #94A3B8
  - Dividers: #E2E8F0
  - Placeholder: #94A3B8

Typography:
  - Screen title: Lora 22px SemiBold
  - Section labels: Raleway 11px SemiBold uppercase, letter-spacing 1.5px
  - Article titles: Lora 16px SemiBold (featured) / Raleway 14px SemiBold (list)
  - Meta text: Raleway 12px Regular
  - Category badges: Raleway 11px SemiBold uppercase
  - Sound card labels: Raleway 12px Medium

Interactive Elements:
  - Category chips filter article/content list in real time
  - Search bar opens full-screen search overlay
  - Sound cards: tap to open Sleep Sounds Player screen
  - "See all" / "Open Player" links navigate to respective screens
  - Article rows navigate to Article Detail screen
  - Bookmark icon saves article to "Saved" list

Accessibility:
  - Category chips have aria-selected state. Active conveyed with both color and text weight. Sufficient contrast for all badges. Touch targets 44×44px minimum.

Generate: Mobile Library / content hub screen, LIGHT MODE, editorial wellness magazine aesthetic, mix of sound cards and article list, clean card layout, teal and cyan accents on white, professional health app design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Library — Content Hub
Purpose: Dark mode variant. Central destination for sleep education content, guided sounds, habits, and science articles.

Visual Style: Soft UI Evolution — Dark Mode. Deep slate #0F172A background, surface cards #1E293B, borders #334155. Glowing cyan and mint accents on dark. Editorial dark theme — think premium dark magazine or Pocket app in dark mode. Warm, readable, immersive.

Layout (Mobile, 375x812px):

TOP BAR:
  - App bar: background #0F172A, 1px border-bottom #1E293B
  - Title: "Library" — Lora 22px SemiBold, color #F8FAFC
  - Search icon: #CBD5E1

SEARCH BAR:
  - Background: #1E293B, no border
  - Placeholder: #475569
  - Icons: #475569

CATEGORY CHIPS ROW:
  - Active chip: background #22D3EE, text #0F172A
  - Inactive chip: background #1E293B, text #64748B, 1px border #334155

SECTION — "Recommended for You":
  - Section label: #475569
  - Featured cards: bg #1E293B, border #334155, soft glow shadow rgba(34,211,238,0.06)
    Card thumbnails: gradient overlays remain vibrant (teal→blue, green→teal)
    Title text: #F8FAFC, meta text: #64748B

SECTION — "Sleep Sounds" (Quick Access):
  - Sound cards: bg #1E293B, border #334155
  - Card text: #CBD5E1
  - Playing indicator: #22D3EE animated pulse

SECTION — "Browse Topics":
  - Topic cards retain gradient backgrounds but slightly dimmed (opacity 0.85)
  - All text: #F8FAFC, sub-text: #CBD5E1 (adjusted for dark contrast)

ARTICLE LIST:
  - Row bg: transparent (on #0F172A)
  - Dividers: #1E293B
  - Thumbnails: same category color bgs (teal, green, purple, blue), adjusted for dark
  - Category badges: same colors, adjusted opacity (#22D3EE20 bg, #22D3EE text etc.)
  - Title: #F8FAFC
  - Meta: #64748B
  - Bookmark icon: #475569

Bottom Navigation (Dark):
  - Bar background: #1E293B, 1px border-top #334155, height 64dp
  - Active: Library — #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
  - Background: #0F172A
  - App bar: #0F172A
  - Card surface: #1E293B
  - Search bar bg: #1E293B
  - Active chip: #22D3EE bg, #0F172A text
  - Body text: #F8FAFC
  - Secondary text: #CBD5E1
  - Tertiary text: #64748B
  - Dividers: #334155
  - Border: #334155

Typography: (same scale as Light Mode)
  - Screen title: Lora 22px SemiBold, color #F8FAFC
  - Section labels: Raleway 11px SemiBold uppercase, color #475569
  - Article titles: Lora 16px SemiBold #F8FAFC (featured) / Raleway 14px SemiBold #F8FAFC (list)
  - Meta: Raleway 12px Regular #64748B

Interactive Elements: (same as Light Mode)

Accessibility:
  - All text meets WCAG AA on dark backgrounds. Cyan (#22D3EE) on #0F172A = 8.1:1 contrast, well above threshold.

Generate: Mobile Library / content hub screen, DARK MODE, editorial dark magazine aesthetic, slate background with glowing cyan accents, immersive dark wellness content hub.
```

---

### Prompt 18: Premium Paywall

**☀️ Light Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Premium Upgrade — Paywall / Subscription Screen
Purpose: Conversion screen shown when user taps "Upgrade to Premium" from Profile or Settings, or when they hit a free-tier limit. Communicates premium value clearly and drives subscription. Designed as a full-screen modal (no bottom nav). This screen is critical for revenue.

Visual Style: Soft UI Evolution — Light Mode. Premium feel. Clean white background with a standout gradient hero area (teal-to-deep-blue) at top. Feature list below with clear iconography. Dual plan selector toggle (Monthly/Annual). Strong primary CTA. Trust signals at bottom. No clutter — every pixel earns its place.

Layout (Mobile, 375x812px, modal — no bottom nav):

DISMISS AREA:
  - Close button (X icon): top-right, 16px from edges, #475569, 44×44px tap target

HERO SECTION (gradient bg #0891B2 → #1E3A5F, ~220px tall):
  - Centered moon + stars illustration: crescent moon in #F8FAFC, star particles, energy glow rings — illustrative, not photorealistic, 96px tall
  - Title: "Unlock Your Full Sleep Potential" — Lora 26px Bold, color #FFFFFF, center-aligned, max 280px width, multi-line
  - Subtitle: "Science-backed sleep mastery, personalized to you" — Raleway 14px Regular, color rgba(248,250,252,0.80), center

FEATURE LIST SECTION (white bg, 24px top padding):
  - Section label: "WHAT YOU GET WITH RISE PREMIUM" — Raleway 11px SemiBold uppercase, #94A3B8, center
  - 16px top margin
  - Feature rows (6 rows, each 52px tall, 16px horizontal padding):
    ✦ Row 1: icon (energy bolt, #F97316 24px) | "Unlimited Energy Timeline" bold | "See your full 24-hour energy forecast" sub
    ✦ Row 2: icon (calendar, #0891B2) | "Full Sleep History" | "Access all past logs, no 30-day limit"
    ✦ Row 3: icon (robot/AI star, #8B5CF6) | "AI Sleep Coach" | "Personalized daily recommendations"
    ✦ Row 4: icon (chart trending, #059669) | "Advanced Sleep Insights" | "Weekly reports, trends, correlations"
    ✦ Row 5: icon (alarm, #3B82F6) | "Smart Alarm Pro" | "Wake at your optimal sleep stage, every night"
    ✦ Row 6: icon (export, #F59E0B) | "Data Export" | "Export to CSV, Apple Health, Google Fit"
  - Row layout: icon (36px box, #F1F5F9 bg, 10px radius) 16px gap | text column (title Raleway 15px SemiBold #0F172A, sub Raleway 13px Regular #64748B) — all left-aligned
  - Each row has green checkmark (✓) on the right: #10B981, 20px

PLAN SELECTOR TOGGLE (32px top padding):
  - Centered toggle pill: 280px wide, 48px tall, 24px radius, background #F1F5F9
  - Two segments: "Monthly" | "Annual" — Raleway 14px
  - Active segment (Annual): background #0891B2 pill inset, text #FFFFFF SemiBold
  - Inactive segment (Monthly): text #475569 Regular
  - "SAVE 40%" badge: positioned top-right of toggle, pill shape, background #F97316, text #FFFFFF, Raleway 11px SemiBold, 16px horizontal padding, 6px vertical
  - PRICE DISPLAY below toggle (16px gap):
    Annual selected: "$3.99/month" — Lora 32px SemiBold #0F172A | "billed $47.99/year" — Raleway 13px #64748B
    Small comparison text: "vs $6.99/month billed monthly" — Raleway 12px #94A3B8, strikethrough on $6.99

CTA BUTTON:
  - 24px top margin
  - Full width (343px), 56px height, 28px radius
  - Background: gradient #0891B2 → #22D3EE (left to right)
  - Text: "Start 7-Day Free Trial" — Raleway 16px Bold, #FFFFFF
  - Shadow: 0px 4px 16px rgba(8,145,178,0.35)
  - Below button (12px gap): "Cancel anytime. No charge for 7 days." — Raleway 13px Regular #94A3B8, center

TRUST SIGNALS ROW:
  - 24px top margin
  - 3 equally spaced trust items, each ~100px wide, centered column layout:
    ⭐ "4.9 Stars" / "12K Reviews"
    🔒 "Secure" / "256-bit SSL"
    🔄 "Refund" / "30-day policy"
  - Icon: 20px, color #0891B2; title: Raleway 13px SemiBold #0F172A; sub: Raleway 11px #94A3B8

LEGAL FOOTER:
  - 24px top margin
  - "By continuing, you agree to our Terms of Service and Privacy Policy" — Raleway 11px Regular #CBD5E1, center, max 300px width
  - "Terms of Service" and "Privacy Policy" are #0891B2 (tappable links)

Colors (Light Mode):
  - Hero gradient: #0891B2 → #1E3A5F
  - Background: #FFFFFF
  - Feature icon bg: #F1F5F9
  - Plan toggle bg: #F1F5F9
  - Active plan: #0891B2
  - CTA gradient: #0891B2 → #22D3EE
  - Save badge: #F97316
  - Checkmarks: #10B981
  - Primary text: #0F172A
  - Secondary text: #64748B
  - Tertiary text: #94A3B8
  - Legal: #CBD5E1

Typography:
  - Hero title: Lora 26px Bold
  - Section label: Raleway 11px SemiBold uppercase
  - Feature title: Raleway 15px SemiBold
  - Feature subtitle: Raleway 13px Regular
  - Price: Lora 32px SemiBold
  - CTA: Raleway 16px Bold
  - Legal: Raleway 11px Regular

Interactive Elements:
  - Monthly/Annual toggle: tapping re-prices the CTA section instantly
  - "Start 7-Day Free Trial": initiates in-app purchase flow (App Store / Play Store sheet)
  - "Cancel anytime" / legal links: tappable
  - Close (X): dismisses modal

Accessibility:
  - CTA button minimum 56px height (highly accessible). Price change on toggle announced via ARIA live region. Gradient hero bg + white text = 7.2:1 contrast ratio.

Generate: Mobile premium paywall screen, LIGHT MODE, premium wellness subscription conversion screen, gradient hero at top, clean feature list with icons, dual plan toggle with "Annual" selected and "SAVE 40%" badge, strong gradient CTA button, trust signals row, professional and conversion-optimized design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Premium Upgrade — Paywall / Subscription Screen
Purpose: Dark mode variant of the premium upgrade conversion screen.

Visual Style: Soft UI Evolution — Dark Mode. Deep slate #0F172A base. Hero gradient deepened: #0F172A → #0C3447 (very deep teal-black). Card surfaces #1E293B. Glowing CTA button. Stars/glow effects in hero feel more natural in dark — lean into the night sky aesthetic.

Layout (Mobile, 375x812px, modal — no bottom nav):

DISMISS AREA:
  - Close X: #94A3B8

HERO SECTION (bg: radial gradient from #0C3447 to #0F172A, 220px):
  - Same moon + stars illustration but now MORE vibrant: moon #F8FAFC, stars #22D3EE with glow effect (drop-shadow rgba(34,211,238,0.5))
  - Title: "Unlock Your Full Sleep Potential" — Lora 26px Bold #F8FAFC
  - Subtitle: Raleway 14px #94A3B8

FEATURE LIST SECTION (bg #0F172A):
  - Section label: Raleway 11px SemiBold uppercase, #475569
  - Feature rows (same icons, colors remain vibrant as accent):
    Icon boxes: bg #1E293B (instead of #F1F5F9)
    Titles: #F8FAFC, subs: #64748B
    Checkmarks: #34D399 (mint, dark mode accent variant)

PLAN SELECTOR TOGGLE:
  - Toggle pill: bg #1E293B, border 1px #334155
  - Active segment (Annual): bg #22D3EE, text #0F172A
  - Inactive: #64748B
  - "SAVE 40%" badge: #FB923C bg (coral, dark mode variant), #FFFFFF text
  - Price: "3.99/month" Lora 32px SemiBold #F8FAFC, billing sub #64748B, comparison strikethrough #475569

CTA BUTTON:
  - Gradient: #0891B2 → #22D3EE with stronger glow shadow: 0px 4px 24px rgba(34,211,238,0.40)
  - Text: #0F172A (dark text on bright gradient, better contrast in dark mode)
  - "Cancel anytime." text: #64748B

TRUST SIGNALS:
  - Icons: #22D3EE, titles: #CBD5E1, subs: #475569

LEGAL FOOTER:
  - Text: #475569
  - Links: #22D3EE

Colors (Dark Mode):
  - Background: #0F172A
  - Hero bg: radial #0C3447 → #0F172A
  - Card/feature bg: #1E293B
  - Toggle bg: #1E293B, border #334155
  - Active plan: #22D3EE
  - CTA gradient: #0891B2 → #22D3EE
  - Save badge: #FB923C
  - Checkmarks: #34D399
  - Primary text: #F8FAFC
  - Secondary text: #64748B
  - Tertiary text: #475569

Typography: (same scale as Light Mode, colors as above)

Interactive Elements: (same as Light Mode)

Accessibility:
  - #22D3EE on #0F172A = 8.1:1 contrast. CTA button #0F172A text on gradient = sufficient contrast.

Generate: Mobile premium paywall screen, DARK MODE, deep slate night sky aesthetic, glowing cyan moon illustration, vibrant feature icons, dark plan toggle with cyan "Annual" selected, glowing gradient CTA, premium dark wellness design.
```

---

### Prompt 19: Sleep Sounds Player

**☀️ Light Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Sleep Sounds — Audio Player
Purpose: Dedicated screen for browsing and playing sleep sounds, white noise, nature sounds, and binaural beats. Accessible from the Library tab and from Dashboard Quick Actions "Sounds" button. Promotes relaxation and sleep onset. Active state shows a floating mini-player bar at the bottom (above the nav bar).

Visual Style: Soft UI Evolution — Light Mode. Soothing, immersive feel — slightly elevated from standard screens. Sound cards with gradient icon backgrounds. When a sound is playing, a subtle animated waveform or pulse ring appears. Clean grid layout. Feels calm and quiet.

Layout (Mobile, 375x812px):

TOP BAR:
  - Back arrow (left): #475569 — returns to Library or Dashboard (context-dependent)
  - Title: "Sleep Sounds" — Lora 20px SemiBold, center, #0F172A
  - Timer icon (right): clock icon #475569 — opens sleep timer dialog (stop after 15/30/45/60 min)

CATEGORY CHIPS (horizontal scroll):
  - Chips: "All" (active) | "Nature" | "Rain" | "Ocean" | "White Noise" | "Binaural" | "Meditation"
  - Active: #0891B2 bg, #FFFFFF text
  - Inactive: #F1F5F9 bg, #475569 text

SOUNDS GRID (2-column, 16px margin, 12px gap):
  Each sound card (165x160px, 16px radius, white bg, 1px border #E2E8F0, soft shadow):
    - Top half (80px): gradient background (unique per category), centered icon 48px in white
    - Bottom section (80px): padding 12px
      • Sound name: Raleway 15px SemiBold #0F172A
      • Subcategory: Raleway 12px Regular #94A3B8 (e.g., "Nature · 8h loop")
      • Play button: circular 32px, #0891B2 bg, white play triangle icon
      • If PLAYING: play button replaced by pause icon + animated sound wave rings emanating outward in #22D3EE (CSS animation, 2 rings)

  Sound cards content:
    Card 1: gradient bg (rain blue #1D4ED8→#3B82F6), rain drop icon, "Rain" / "Nature · 8h loop"
    Card 2: gradient bg (ocean teal #0891B2→#22D3EE), wave icon, "Ocean Waves" / "Nature · 4h loop"
    Card 3: gradient bg (forest green #059669→#34D399), leaf icon, "Forest Night" / "Nature · 6h loop"
    Card 4: gradient bg (warm gray #64748B→#94A3B8), fan icon, "White Noise" / "White Noise · 8h loop"
    Card 5: gradient bg (deep purple #6D28D9→#8B5CF6), brain icon, "Binaural Alpha" / "Binaural · 60 min" — PREMIUM badge top-right: #F97316 pill "PRO"
    Card 6: gradient bg (amber gold #B45309→#F59E0B), bowl/bell icon, "Tibetan Bowls" / "Meditation · 30 min"
    Card 7: gradient bg (midnight blue #1E3A5F→#1D4ED8), stars icon, "Deep Space" / "Ambient · 8h loop" — PRO badge
    Card 8: gradient bg (pink lavender #9D174D→#DB2777), fire/flicker icon, "Fireplace" / "Ambient · 4h loop"

PLAYING NOW BAR (floating, appears when a sound is active):
  - 343px wide, 68px tall, 16px radius, 8px from bottom of content (above nav bar)
  - Background: #0F172A (contrasting dark on light screen)
  - Left: sound gradient icon 40px (matches playing sound card)
  - Center: sound name Raleway 14px SemiBold #F8FAFC | "Now Playing" Raleway 11px #94A3B8 below
  - Right side: [pause button 32px white icon on #1E293B circle] [timer label Raleway 11px #22D3EE "58:32" countdown]
  - Animated waveform: 3 thin bars animating up/down in #22D3EE between name and timer

Bottom Navigation:
  - Active: Library (#0891B2, 3px indicator)
  - Others: inactive

Colors (Light Mode):
  - Background: #FAFBFC
  - Card surface: #FFFFFF
  - Category chips active: #0891B2
  - Sound card icon bg: category gradients (unique per sound)
  - Playing bar: #0F172A background, #F8FAFC text, #22D3EE accents
  - Play button: #0891B2
  - PRO badge: #F97316 bg, #FFFFFF text
  - Border: #E2E8F0

Typography:
  - Screen title: Lora 20px SemiBold
  - Sound name: Raleway 15px SemiBold
  - Sound meta: Raleway 12px Regular
  - Playing bar text: Raleway 14px SemiBold / 11px Regular
  - Timer: Raleway 11px SemiBold #22D3EE

Interactive Elements:
  - Category chips filter sounds list
  - Play/pause button on each card starts/pauses audio
  - Timer icon opens dialog: "Stop after 15 / 30 / 45 / 60 min / Never"
  - PRO badge: tapping opens Premium Paywall screen
  - Playing bar: tap to expand to full player (not a separate prompt — handled inline)

Accessibility:
  - Playing state conveyed with both animation AND pause icon (not animation alone). Timer countdown has aria-live. Gradient backgrounds have white icons = sufficient contrast.

Generate: Mobile sleep sounds player screen, LIGHT MODE, calming 2-column sound grid with gradient icon cards, horizontal category chips, dark floating "Now Playing" mini-bar at bottom, animated waveform on active sound card, soothing wellness audio app design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Sleep Sounds — Audio Player
Purpose: Dark mode variant. The deep dark background makes the vibrant gradient sound cards pop dramatically — this screen looks especially striking in dark mode.

Visual Style: Soft UI Evolution — Dark Mode. #0F172A base, #1E293B cards. The colorful gradient sound cards are vivid against the dark slate. The Playing Now bar flips to a light elevated surface since the screen is now dark (inverted luminosity treatment).

Layout (Mobile, 375x812px):

TOP BAR:
  - Bar bg: #0F172A, border-bottom #1E293B
  - Title: "Sleep Sounds" — Lora 20px SemiBold, #F8FAFC
  - Icons: #94A3B8

CATEGORY CHIPS:
  - Active: #22D3EE bg, #0F172A text
  - Inactive: #1E293B bg, #64748B text, 1px border #334155

SOUNDS GRID:
  - Card bg: #1E293B, border: 1px #334155, shadow: 0px 4px 12px rgba(0,0,0,0.3)
  - Gradient icon tops: SAME vibrant gradients (they pop more on dark bg)
  - Sound name: #F8FAFC, Meta: #475569
  - Play button: #22D3EE bg, #0F172A icon
  - Animated waveform rings: #22D3EE on dark card bg — very visible
  - PRO badge: #FB923C bg, #FFFFFF text

PLAYING NOW BAR:
  - Inverted in dark mode: #F8FAFC bg (white bar on dark screen)
  - Left gradient icon: same as playing sound
  - Center: sound name Raleway 14px SemiBold #0F172A | "Now Playing" Raleway 11px #475569
  - Waveform: #0891B2 bars (contrasts on white bar)
  - Pause: #0F172A icon on #F1F5F9 circle
  - Timer: #0891B2 text

Bottom Navigation (Dark):
  - Active: Library #22D3EE, 3px indicator
  - Inactive: #64748B

Colors (Dark Mode):
  - Background: #0F172A
  - Card surface: #1E293B
  - Active chip: #22D3EE
  - Sound card gradients: unchanged (see Light prompt)
  - Playing bar: #F8FAFC bg (inverted)
  - Play button: #22D3EE
  - Border: #334155

Typography: (same scale, adjusted colors as above)

Interactive Elements: (same as Light Mode)

Accessibility:
  - Inverted playing bar ensures contrast. #22D3EE on dark = 8.1:1. White playing bar with dark text = 16:1.

Generate: Mobile sleep sounds player screen, DARK MODE, vibrant gradient sound cards against deep slate background, glowing cyan category chips, white inverted "Now Playing" bar, night-mode calming audio design.
```

---

### Prompt 20: Smart Alarm

**☀️ Light Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Smart Alarm — Intelligent Wake Configuration
Purpose: Configure a science-backed smart alarm that wakes the user at the optimal point in their sleep cycle, within a configurable wake window. Accessible via Dashboard Quick Actions "Smart Alarm" button. Not a standard timer — it intelligently detects the lightest sleep stage within the window to minimize grogginess.

Visual Style: Soft UI Evolution — Light Mode. Calm and precise. The alarm time picker is the hero — large and central. Supporting settings are clean cards below. Informational science card explains the "why". Primary #0891B2 for active elements.

Layout (Mobile, 375x812px):

TOP BAR:
  - Back arrow (left): returns to Dashboard, #475569
  - Title: "Smart Alarm" — Lora 20px SemiBold, center, #0F172A
  - Enable toggle (right): iOS-style toggle switch, ON = #0891B2, OFF = #CBD5E1

ALARM TIME PICKER (hero element, centered, 32px top margin):
  - Large iOS-style scroll drum time picker: 320px wide, 180px tall
  - Three columns: [Hours  |  Minutes  |  AM/PM]
  - Selected row (center): Lora 40px Bold, #0F172A, highlighted with subtle #0891B210 band behind it
  - Adjacent rows above/below: Lora 28px Regular, #94A3B8 (faded, scrolling context)
  - Separator colons: Lora 36px Bold, #0F172A
  - Default time shown: 7:00 AM

NEXT ALARM STATUS CARD (16px margin, 16px radius, white bg, 1px border #E2E8F0, soft shadow):
  - 16px top margin below picker
  - Left: alarm bell icon #0891B2 36px in #0891B20D bg circle 52px
  - Right text column:
    Title: "Alarm set for tomorrow" — Raleway 15px SemiBold #0F172A
    Sub: "7:00 AM · Wake window: 6:30 – 7:00 AM" — Raleway 13px Regular #64748B
  - Status badge (right edge): pill "ACTIVE" — #10B981 bg, #FFFFFF text, Raleway 11px SemiBold

WAKE WINDOW SETTING CARD (16px margin, white bg, 16px radius, 1px border):
  - Card title row: "Wake Window" — Raleway 15px SemiBold #0F172A | info icon (ⓘ) #94A3B8 right
  - Description: "Rise will wake you within this window at the lightest sleep stage" — Raleway 13px Regular #64748B (2 lines)
  - 24px top margin: slider component
    Slider track: 343px, 6px height, 8px radius
    Track fill (left of thumb): #0891B2 gradient
    Thumb: 24px circle #FFFFFF, 2px border #0891B2, shadow 0px 2px 8px rgba(0,0,0,0.15)
    Left label: "0 min" — Raleway 12px #94A3B8
    Right label: "60 min" — Raleway 12px #94A3B8
    Current value callout above thumb: pill "30 min" — #0891B2 bg, #FFFFFF text, Raleway 13px SemiBold

ALARM SETTINGS CARD (16px margin, white bg, 16px radius, 1px border):
  - Card title: "Alarm Settings" — Raleway 15px SemiBold #0F172A
  - Row 1: speaker icon | "Alarm Sound" text + sub "Gentle Rise (Default)" | chevron right — full row, 52px height, 1px divider below
  - Row 2: vibration icon | "Vibration" | iOS toggle (ON, #0891B2)
  - Row 3: moon icon | "Snooze" | toggle (OFF, #CBD5E1) — with sub "Smart Alarm disables snooze for best results" Raleway 11px Regular #94A3B8 below toggle

HOW IT WORKS CARD (16px margin, teal bg gradient #0891B2→#22D3EE, 16px radius):
  - Title: "How Smart Alarm Works" — Raleway 15px SemiBold #FFFFFF
  - Body: "Instead of waking you at a fixed time, Smart Alarm monitors your sleep cycles and wakes you during the lightest stage within your chosen window — minimizing grogginess." — Raleway 13px Regular rgba(248,250,252,0.85), 3 lines
  - Bottom icon row (3 items, centered, 24px gap): 
    [🌊 "Detects sleep cycles" Raleway 11px #FFFFFF] | [⏰ "Finds lightest stage" #FFFFFF] | [☀️ "Wakes you gently" #FFFFFF]

Bottom Navigation:
  - Active: Dashboard (#0891B2, 3px indicator)
  - Others: inactive

Colors (Light Mode):
  - Background: #FAFBFC
  - Cards: #FFFFFF bg, #E2E8F0 border
  - Time picker selected: #0891B210 highlight band
  - Slider fill: #0891B2
  - Active toggle: #0891B2
  - How-it-works card: #0891B2 → #22D3EE gradient
  - Status badge: #10B981
  - Primary text: #0F172A
  - Secondary text: #64748B
  - Tertiary: #94A3B8

Typography:
  - Screen title: Lora 20px SemiBold
  - Time picker selected: Lora 40px Bold
  - Time picker adjacent: Lora 28px Regular
  - Card titles: Raleway 15px SemiBold
  - Body / descriptions: Raleway 13px Regular
  - Settings rows: Raleway 15px Regular (label) + 13px Regular (sub)
  - Info card sub: Raleway 11px Regular

Interactive Elements:
  - Top-right toggle: enables/disables smart alarm system-wide
  - Time picker: scroll drum to set wake target time
  - Wake window slider: drag to set 0–60 min window
  - Alarm Sound row: opens sound picker sheet
  - Vibration toggle: on/off
  - Snooze toggle: on/off (locked to OFF with explanation when Smart Alarm is active)

Accessibility:
  - Slider has accessible value announced (e.g., "Wake window: 30 minutes"). Time picker columns each have aria-label. Toggle state announced to screen readers.

Generate: Mobile smart alarm configuration screen, LIGHT MODE, large iOS-style time picker drum as hero, wake window slider, teal informational card at bottom, clean settings rows, intelligent wellness alarm UI design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Smart Alarm — Intelligent Wake Configuration
Purpose: Dark mode variant. The dark background makes this feel more natural as a "night configuration" screen — you're setting an alarm before bed.

Visual Style: Soft UI Evolution — Dark Mode. #0F172A, #1E293B cards, cyan accents. The time picker especially looks elegant against slate.

Layout (Mobile, 375x812px):

TOP BAR:
  - bg #0F172A, title #F8FAFC, back icon #94A3B8
  - Enable toggle (right): ON = #22D3EE

ALARM TIME PICKER:
  - Highlight band: #22D3EE12
  - Selected row: Lora 40px Bold #F8FAFC
  - Adjacent rows: Lora 28px Regular #475569

NEXT ALARM STATUS CARD:
  - bg #1E293B, border #334155
  - Alarm icon: #22D3EE on #22D3EE15 circle
  - Title: #F8FAFC, sub: #64748B
  - "ACTIVE" badge: #34D399 bg, #0F172A text

WAKE WINDOW CARD:
  - bg #1E293B, border #334155
  - Title: #F8FAFC, description: #64748B
  - Slider track fill: #22D3EE, thumb: #1E293B with #22D3EE border
  - Callout pill: #22D3EE bg, #0F172A text

ALARM SETTINGS CARD:
  - bg #1E293B, border #334155
  - Rows: icon #94A3B8, label #F8FAFC, sub #475569, divider #334155
  - Active toggle (Vibration): #22D3EE
  - Inactive toggle: #334155

HOW IT WORKS CARD:
  - Dark mode variant: bg #1E293B, 1px border #22D3EE30
  - Cyan title bar accent: 3px top radius left bar #22D3EE
  - Title: #22D3EE, body: #94A3B8
  - Icon row items: #64748B icons, #94A3B8 text (muted, less visual distraction)

Bottom Navigation (Dark):
  - Active: Dashboard #22D3EE, indicator
  - Inactive: #64748B

Colors (Dark Mode):
  - Background: #0F172A
  - Cards: #1E293B, border #334155
  - Picker highlight: #22D3EE12
  - Slider: #22D3EE
  - Toggle ON: #22D3EE
  - Primary text: #F8FAFC
  - Secondary: #64748B
  - Tertiary: #475569

Typography: (same scale, dark colors above)

Interactive Elements: (same as Light Mode)

Accessibility:
  - #22D3EE on #1E293B = 6.8:1, passes AA. Subtle highlight band purely decorative (not sole indicator of selection).

Generate: Mobile smart alarm configuration screen, DARK MODE, elegant time picker on deep slate, glowing cyan slider and toggle accents, night-mode pre-sleep configuration aesthetic.
```

---

### Prompt 21: Forgot Password

**☀️ Light Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Forgot Password — Password Reset Request
Purpose: Auth flow screen shown when user taps "Forgot password?" on the Login screen. User enters their email, receives a reset link. Shows a success state (same screen, content swaps) after submission. No bottom nav (auth flow). Simple, reassuring, friction-free.

Visual Style: Soft UI Evolution — Light Mode. Auth flow consistency with Login/Sign-Up screens. Centered single-column layout. Illustrative email/lock icon at top. Clear heading, supporting text. Single input. Primary CTA. Minimal — users are already in a recovery mindset, reduce stress.

Layout (Mobile, 375x812px, no bottom nav — 2 states: Request + Sent):

STATE 1 — Reset Request:

TOP BAR:
  - Back arrow (left): #475569, returns to Login
  - No title in app bar (the heading is on the page)

ILLUSTRATION (centered, 96px top from safe area):
  - 96px circular icon bg: #0891B20D
  - Inside: lock with circular arrow (reset icon) — 48px, #0891B2 stroke, clean line art style

HEADING BLOCK (centered, 24px top margin):
  - Title: "Forgot your password?" — Lora 28px SemiBold, #0F172A, center
  - Subtitle: "No worries. Enter the email address you signed up with and we'll send you a reset link." — Raleway 15px Regular, #64748B, center, max 300px width, line-height 1.6

EMAIL INPUT (32px top margin, 16px horizontal margin):
  - Label: "Email address" — Raleway 13px Regular #475569, above input, 8px below label
  - Input: full width (343px), 52px height, 12px radius
  - bg #FFFFFF, 1px border #E2E8F0
  - Placeholder: "you@example.com" — Raleway 15px Regular #94A3B8
  - Left icon: envelope icon #94A3B8 inside input
  - Focus state: 2px border #0891B2, soft focus ring rgba(8,145,178,0.10)

CTA BUTTON (24px top margin):
  - Full width 343px, 52px height, 12px radius
  - bg #0891B2, text "Send Reset Link" — Raleway 16px SemiBold #FFFFFF
  - Shadow: 0px 4px 12px rgba(8,145,178,0.25)

BACK TO LOGIN LINK (20px top margin, centered):
  - "← Back to Login" — Raleway 14px SemiBold #0891B2, 44px tap target

--- (empty space below — minimal, breathing room)

STATE 2 — Email Sent (same screen, content replaced, no navigation change):

ILLUSTRATION:
  - New icon: circular #10B98110 bg, checkmark inside open envelope — #10B981 stroke, 48px

HEADING BLOCK:
  - Title: "Check your inbox" — Lora 28px SemiBold #0F172A
  - Subtitle: "We've sent password reset instructions to yourname@email.com. Check your spam folder if you don't see it within a few minutes." — Raleway 15px Regular #64748B, center, max 300px

RESEND SECTION (32px top margin, centered):
  - "Didn't receive it?" — Raleway 14px Regular #94A3B8
  - "Resend email" button — Raleway 14px SemiBold #0891B2 (text button)
  - 60-second cooldown: during cooldown, "Resend in 58s" — Raleway 14px Regular #94A3B8, non-tappable

BACK LINK:
  - "← Back to Login" — Raleway 14px SemiBold #0891B2

Colors (Light Mode):
  - Background: #FAFBFC
  - Illustration bg: #0891B20D (request state) / #10B98110 (sent state)
  - Icon: #0891B2 (request) / #10B981 (sent)
  - Input: #FFFFFF bg, #E2E8F0 border
  - CTA: #0891B2
  - Link: #0891B2
  - Primary text: #0F172A
  - Secondary text: #64748B
  - Placeholder: #94A3B8
  - Success icon: #10B981

Typography:
  - Title: Lora 28px SemiBold
  - Subtitle: Raleway 15px Regular
  - Input label: Raleway 13px Regular
  - Input text: Raleway 15px Regular
  - CTA: Raleway 16px SemiBold
  - Link: Raleway 14px SemiBold
  - Helper text: Raleway 14px Regular

Interactive Elements:
  - Back arrow: returns to Login
  - Email input: standard keyboard, email type
  - "Send Reset Link": submits email, triggers state transition to Sent view
  - "Resend email": retriggerable after 60-second cooldown
  - "Back to Login": navigates to Login screen

Accessibility:
  - Error state (bad email format): input border #EF4444, error message below "Please enter a valid email address", Raleway 13px #EF4444. State transition to "Sent" announced via accessibility announcement.

Generate: Mobile forgot password screen, LIGHT MODE, showing BOTH states side-by-side or as primary + inset — lock icon request state on left, inbox check confirmation state on right. Minimal, reassuring auth recovery flow, clean wellness app design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Forgot Password — Password Reset Request
Purpose: Dark mode variant of the forgot password / reset flow.

Visual Style: Soft UI Evolution — Dark Mode. Consistent with Login dark (Prompt 14). Deep slate background, cyan accents.

Layout (Mobile, 375x812px, no bottom nav — same 2-state structure):

TOP BAR: bg #0F172A, back icon #94A3B8

STATE 1 — Reset Request:
  - Illustration bg: #22D3EE12 circle; lock icon: #22D3EE stroke
  - Title: Lora 28px SemiBold #F8FAFC
  - Subtitle: Raleway 15px Regular #64748B
  - Input: bg #1E293B, border #334155, placeholder #475569, left icon #475569
    Focus state: 2px border #22D3EE, ring rgba(34,211,238,0.12)
    Input text: Raleway 15px Regular #F8FAFC
  - CTA button: bg #22D3EE, text "Send Reset Link" Raleway 16px SemiBold #0F172A
    Shadow: 0px 4px 12px rgba(34,211,238,0.25)
  - Back link: #22D3EE

STATE 2 — Email Sent:
  - Illustration bg: #34D39912 circle; envelope icon: #34D399 stroke
  - Title: #F8FAFC, subtitle: #64748B
  - Resend text: #475569, "Resend email" link: #22D3EE
  - Back link: #22D3EE

Colors (Dark Mode):
  - Background: #0F172A
  - Input bg: #1E293B, border #334155
  - CTA: #22D3EE bg, #0F172A text
  - Icon (request): #22D3EE
  - Icon (sent): #34D399
  - Primary text: #F8FAFC
  - Secondary text: #64748B
  - Placeholder: #475569
  - Links: #22D3EE

Typography: (same scale, dark colors above)

Interactive Elements: (same as Light Mode)

Accessibility:
  - Error state: #F87171 border (softer red for dark mode), error text #F87171. #22D3EE on #0F172A passes AA.

Generate: Mobile forgot password screen, DARK MODE, deep slate background, cyan accent icon and CTA, minimal auth recovery UI, both request and sent states visible.
```

---

### Prompt 22: Edit Profile

**☀️ Light Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Edit Profile — Personal Information & Sleep Settings
Purpose: Allows users to edit their display name, personal details (date of birth, biological sex, height, weight), chronotype, and sleep goal. Accessible from Profile screen and Settings. A save action commits changes. No bottom nav — presented as a pushed navigation screen.

Visual Style: Soft UI Evolution — Light Mode. Form-style layout but not clinical — humanized with a profile photo section as the hero. Grouped form sections with section headers. Feels like a premium wellness app profile editor, not a settings form.

Layout (Mobile, 375x812px, scrollable — no bottom nav):

TOP BAR:
  - Back arrow (left): "Cancel" — Raleway 15px Regular #475569
  - Title: "Edit Profile" — Lora 18px SemiBold, center, #0F172A
  - Save button (right): "Save" — Raleway 15px SemiBold #0891B2 (disabled = #CBD5E1 until changes made)

PROFILE PHOTO SECTION (centered, 24px top margin):
  - Avatar circle: 88px diameter, border 3px #0891B2
  - Profile photo placeholder: gradient bg #0891B2→#22D3EE, white silhouette figure icon 40px
  - Camera badge: bottom-right of avatar, 28px circle #0891B2 bg, white camera icon 14px, border 2px #FFFFFF
  - "Change Photo" text link: below avatar, 12px gap, Raleway 14px SemiBold #0891B2, center

FORM SECTION — "Personal Info" (24px top margin):
  - Section header: "PERSONAL INFO" — Raleway 11px SemiBold uppercase, #94A3B8, letter-spacing 1.5px, 16px left margin
  - Grouped card: #FFFFFF bg, 16px radius, 1px border #E2E8F0, 16px margin
    Row 1: "Display Name" label + text input "Alex Johnson" on right — tap opens full input
    Row 2: "Date of Birth" label + "March 15, 1990" on right — tap opens date picker
    Row 3: "Biological Sex" label + "Male" on right — tap opens selection sheet
    Row 4: "Height" label + "5'11" (180cm)" — tap opens unit picker
    Row 5: "Weight" label + "165 lb (75kg)" — tap opens unit picker
  - Each row: 52px height, 16px horizontal padding, 1px divider #F1F5F9 between rows
  - Label: Raleway 15px Regular #0F172A (left)
  - Value: Raleway 15px Regular #64748B (right) + chevron #CBD5E1

FORM SECTION — "Sleep Profile" (24px top margin):
  - Section header: "SLEEP PROFILE" — same label style
  - Grouped card (same style):
    Row 1: "Sleep Goal" label | "8h 0min" value + chevron — opens sleep hour/minute picker
    Row 2: "Chronotype" label | "Intermediate" value + chevron — opens selection: "Early Bird · Intermediate · Night Owl"
    Row 3: "Bedtime" label | "10:30 PM" + chevron — opens time picker
    Row 4: "Wake Time" label | "6:30 AM" + chevron — opens time picker

FORM SECTION — "Account" (24px top margin):
  - Section header: "ACCOUNT"
  - Card:
    Row 1: "Email" label | "alex@example.com" — RIGHT badge "Verified" (#10B98120 bg, #059669 text, Raleway 11px) + no chevron (non-editable)
    Row 2: "Change Password" — Raleway 15px #0891B2, no right value, chevron #CBD5E1

DANGER ZONE SECTION (32px top margin):
  - Section header: "DANGER ZONE" — Raleway 11px SemiBold uppercase, #EF4444, letter-spacing 1.5px
  - Card: #FFFFFF bg, 1px border #EF444420
    Single row: "Delete Account" — Raleway 15px SemiBold #EF4444, centered, 52px height

SAVE BUTTON (floating or sticky bottom, 16px margin):
  - Full width 343px, 52px height, 12px radius
  - Background #0891B2 (active) / #E2E8F0 (disabled, no changes)
  - Text "Save Changes" — Raleway 16px SemiBold #FFFFFF
  - Shadow: 0px 4px 12px rgba(8,145,178,0.25)

Colors (Light Mode):
  - Background: #FAFBFC
  - Form cards: #FFFFFF, border #E2E8F0
  - Avatar border: #0891B2
  - Camera badge: #0891B2
  - Section label: #94A3B8 (normal) / #EF4444 (danger)
  - Row values: #64748B
  - Chevrons: #CBD5E1
  - Save CTA: #0891B2
  - "Verified" badge: #10B98120 bg, #059669 text
  - Delete: #EF4444

Typography:
  - Top bar title: Lora 18px SemiBold
  - Section labels: Raleway 11px SemiBold uppercase
  - Row labels: Raleway 15px Regular
  - Row values: Raleway 15px Regular
  - Save CTA: Raleway 16px SemiBold
  - "Verified" badge: Raleway 11px SemiBold

Interactive Elements:
  - Tapping form rows opens appropriate picker/input (iOS native date picker, custom drum wheel, bottom sheet selection)
  - Camera badge: opens photo picker
  - Save (top-right or bottom CTA): saves and pops navigation
  - Cancel (top-left): discards changes, confirms if unsaved changes exist
  - "Change Password": navigates to separate change-password flow
  - "Delete Account": shows destructive confirmation alert

Accessibility:
  - Form rows act as buttons with aria-label describing action (e.g., "Change display name"). "Verified" badge is purely informational with aria-label "Email verified". Delete row has role="button" with destructive intent conveyed.

Generate: Mobile edit profile screen, LIGHT MODE, avatar hero with camera edit badge, clean grouped form sections for personal info and sleep profile, chevron rows with current values, danger zone section at bottom, polished wellness app profile settings design.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Edit Profile — Personal Information & Sleep Settings
Purpose: Dark mode variant.

Visual Style: Soft UI Evolution — Dark Mode. #0F172A, grouped form cards #1E293B, borders #334155.

Layout (Mobile, 375x812px, scrollable — no bottom nav):

TOP BAR:
  - bg #0F172A, border-bottom #1E293B
  - "Cancel": Raleway 15px Regular #94A3B8
  - "Edit Profile": Lora 18px SemiBold #F8FAFC
  - "Save": Raleway 15px SemiBold #22D3EE (disabled = #334155)

PROFILE PHOTO SECTION:
  - Avatar border: 3px #22D3EE
  - Avatar gradient bg: #0891B2→#22D3EE (same)
  - Camera badge: #22D3EE bg, #0F172A icon, #0F172A border
  - "Change Photo": #22D3EE

FORM CARDS (all):
  - bg #1E293B, border #334155
  - Row labels: #F8FAFC
  - Row values: #64748B
  - Dividers: #334155
  - Chevrons: #475569

SECTION HEADERS:
  - Normal sections: Raleway 11px SemiBold uppercase, #475569
  - "DANGER ZONE": #F87171 (softer red for dark)

"ACCOUNT" SECTION:
  - "Verified" badge: #34D39915 bg, #34D399 text

DANGER ZONE CARD:
  - bg #1E293B, border #F8717120
  - "Delete Account": #F87171

SAVE BUTTON:
  - Active: #22D3EE bg, #0F172A text
  - Disabled: #1E293B bg, #334155 border, #475569 text
  - Shadow: 0px 4px 12px rgba(34,211,238,0.25)

Colors (Dark Mode):
  - Background: #0F172A
  - Card bg: #1E293B, border #334155
  - Avatar border: #22D3EE
  - Save: #22D3EE
  - Primary text: #F8FAFC
  - Secondary text: #64748B
  - Tertiary: #475569
  - Verified: #34D399
  - Delete: #F87171

Typography: (same scale, colors per above)

Interactive Elements: (same as Light Mode)

Accessibility:
  - #22D3EE on #0F172A = 8.1:1. #F87171 on #1E293B = sufficient contrast for danger label.

Generate: Mobile edit profile screen, DARK MODE, deep slate grouped form with cyan accents, avatar with glowing cyan border, clean dark form rows with chevrons, save button in cyan, professional dark wellness profile editor.
```

---

### Prompt 23: Splash / Loading Screen

**☀️ Light Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Splash Screen — App Launch
Purpose: First screen users see when cold-launching the app. Shows while the app initializes (loads local data, checks auth state, runs migrations). Typically 1–2 seconds. Sets the visual tone and brand impression before any content loads. No bottom nav, no interactive elements.

Visual Style: Soft UI Evolution — Light Mode. Centered brand expression. Full-screen off-white background. Large centered logo lockup. Subtle loading indicator. Feels calm, premium, sleepy. No crowding — generous white space. Think the moment before the app wakes you up softly.

Layout (Mobile, 375x812px — full screen, NO safe area content above center point):

FULL SCREEN BACKGROUND:
  - Color: gradient, very subtle — top 60%: #FAFBFC (near white), bottom 40%: #F0F9FF (very faint sky blue)
  - NOT a dramatic gradient — barely perceptible, adds warmth

CENTERED LOGO LOCKUP (absolute center of screen):
  - ICON: crescent moon illustration — 80px width, oriented as a right-facing crescent
    Moon fill: gradient #0891B2 (left edge) → #22D3EE (right edge)
    3 small star dots around moon: #22D3EE, sizes 6px / 4px / 4px
    Subtle glow around moon: drop-shadow 0px 0px 24px rgba(8,145,178,0.25)
  - WORDMARK below icon (16px gap):
    "rise" — Lora 40px Bold, color #0F172A, letter-spacing -1px, lowercase
  - TAGLINE below wordmark (12px gap):
    "Sleep better. Live better." — Raleway 14px Regular, color #64748B, letter-spacing 0.5px

LOADING INDICATOR (positioned 80px below wordmark):
  - Style: 3 small dots animating in sequence (pulse, not spinner)
  - Each dot: 8px circle, 12px gap between
  - Animation: sequential opacity pulse #0891B2 → #22D3EE (left to right, 0.3s stagger each)
  - Inactive dots: #E2E8F0

VERSION STRING (absolute bottom, 32px from safe area bottom):
  - "v1.0.0" — Raleway 12px Regular, color #CBD5E1, center

Colors (Light Mode):
  - Background gradient: #FAFBFC → #F0F9FF
  - Moon gradient: #0891B2 → #22D3EE
  - Star dots: #22D3EE
  - Moon glow: rgba(8,145,178,0.25)
  - Wordmark: #0F172A
  - Tagline: #64748B
  - Loading dots active: #0891B2 → #22D3EE
  - Loading dots inactive: #E2E8F0
  - Version: #CBD5E1

Typography:
  - Wordmark: Lora 40px Bold, letter-spacing -1px, lowercase
  - Tagline: Raleway 14px Regular, letter-spacing 0.5px
  - Version: Raleway 12px Regular

Interactive Elements:
  - None — purely visual/brand screen

Accessibility:
  - Logo has aria-label "Rise — Sleep Tracker". Loading indicator has role="progressbar" with aria-label "Loading". Decorative elements marked aria-hidden.

Generate: Mobile app splash screen, LIGHT MODE, elegant centered brand lockup on near-white background, crescent moon icon with teal-to-cyan gradient, "rise" lowercase serif wordmark below, tagline, 3-dot loading pulse animation, version string at bottom. Minimal, premium, calming first impression.
```

**🌙 Dark Mode**

```
Product: Rise Sleep Tracker — a mobile health app for sleep debt tracking, circadian rhythm optimization, and energy prediction. Built with Flutter for iOS and Android.

Screen: Splash Screen — App Launch
Purpose: Dark mode variant. The dark splash screen is arguably the MORE iconic version — a glowing moon on deep space slate feels entirely on-brand for a sleep app. This is the screen that greets night-mode users when they open the app.

Visual Style: Soft UI Evolution — Dark Mode. Full-screen deep slate. The crescent moon icon GLOWS with a pronounced ambient light halo. The wordmark is crisp white on dark. The 3-dot loader pulses in cyan. Feels like looking at the moon through a window before sleep. Atmospheric and memorable.

Layout (Mobile, 375x812px — full screen):

FULL SCREEN BACKGROUND:
  - Color: radial gradient from screen center outward
    Center: #111827 (slightly lighter — simulates ambient light from the logo)
    Edge: #0A0F1A (very deep near-black slate)
  - The gradient is SUBTLE — creates a vignette "spotlight" effect

CENTERED LOGO LOCKUP (absolute center):
  - ICON: same crescent moon shape, 80px
    Moon fill: gradient #22D3EE (bright edge) → #0891B2 (shadow edge)
    Stars: 3 dots #F8FAFC, same sizes
    Glow: pronounced — drop-shadow 0px 0px 40px rgba(34,211,238,0.45), outer ring rgba(34,211,238,0.12) 60px
  - WORDMARK (16px gap below icon):
    "rise" — Lora 40px Bold, color #F8FAFC
  - TAGLINE (12px gap):
    "Sleep better. Live better." — Raleway 14px Regular, color #64748B, letter-spacing 0.5px

LOADING INDICATOR (80px below wordmark):
  - 3 dots, same animation
  - Active dots: #22D3EE with soft glow rgba(34,211,238,0.30)
  - Inactive dots: #1E293B

VERSION STRING (32px from safe area bottom):
  - "v1.0.0" — Raleway 12px Regular, #334155, center

Colors (Dark Mode):
  - Background: radial #111827 center → #0A0F1A edge
  - Moon: #22D3EE → #0891B2
  - Moon glow: rgba(34,211,238,0.45) strong, rgba(34,211,238,0.12) outer
  - Stars: #F8FAFC
  - Wordmark: #F8FAFC
  - Tagline: #64748B
  - Loader active: #22D3EE with glow
  - Loader inactive: #1E293B
  - Version: #334155

Typography: (same as Light Mode, colors as above)

Interactive Elements: None.

Accessibility: (same as Light Mode)

Generate: Mobile app splash screen, DARK MODE, deep slate near-black background with radial vignette, glowing crescent moon with pronounced atmospheric cyan glow, "rise" white serif wordmark, tagline, 3-dot cyan pulse loader, ultra-atmospheric dark sleep app launch screen.
```

---

### How to Use Stitch Prompts

1. **Copy one grouped prompt** from above — each prompt contains both a **☀️ Light Mode** and a **🌙 Dark Mode** variant. Stitch will generate both screen variants in a single pass.
2. **Open Stitch:** https://stitch.new
3. **Paste prompt** into Stitch input field
4. **Generate design:** Stitch will create the UI layout
5. **Iterate if needed:**
   - Adjust colors: "Make the cards more rounded"
   - Change layout: "Move the chart below the summary"
   - Add details: "Add a shadow to the buttons"
6. **Export:**
   - HTML/CSS for web preview
   - Figma for design handoff
   - Screenshots for documentation
7. **Implement in Flutter:** Use generated design as reference

---

## Flutter Implementation

### Theme Configuration

#### Define Color Schemes

```dart
// lib/theme/app_colors.dart

import 'package:flutter/material.dart';

class AppColors {
  // Light Mode
  static const lightPrimary = Color(0xFF0891B2);
  static const lightSecondary = Color(0xFF22D3EE);
  static const lightAccent = Color(0xFF059669);
  static const lightCTA = Color(0xFFF97316);
  static const lightBackground = Color(0xFFFAFBFC);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightTextPrimary = Color(0xFF0F172A);
  static const lightTextSecondary = Color(0xFF475569);
  static const lightBorder = Color(0xFFE2E8F0);

  // Dark Mode
  static const darkPrimary = Color(0xFF22D3EE);
  static const darkSecondary = Color(0xFF60A5FA);
  static const darkAccent = Color(0xFF34D399);
  static const darkCTA = Color(0xFFFB923C);
  static const darkBackground = Color(0xFF0F172A);
  static const darkSurface = Color(0xFF1E293B);
  static const darkTextPrimary = Color(0xFFF8FAFC);
  static const darkTextSecondary = Color(0xFFCBD5E1);
  static const darkBorder = Color(0xFF334155);

  // Semantic (both modes)
  static const success = Color(0xFF10B981);
  static const successDark = Color(0xFF34D399);
  static const warning = Color(0xFFF59E0B);
  static const warningDark = Color(0xFFFBBF24);
  static const error = Color(0xFFEF4444);
  static const errorDark = Color(0xFFF87171);
  static const info = Color(0xFF3B82F6);
  static const infoDark = Color(0xFF60A5FA);
}
```

---

#### Create Color Schemes

```dart
// lib/theme/color_schemes.dart

import 'package:flutter/material.dart';
import 'app_colors.dart';

const lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColors.lightPrimary,
  onPrimary: Colors.white,
  secondary: AppColors.lightSecondary,
  onSecondary: Colors.white,
  tertiary: AppColors.lightAccent,
  onTertiary: Colors.white,
  error: AppColors.error,
  onError: Colors.white,
  surface: AppColors.lightSurface,
  onSurface: AppColors.lightTextPrimary,
  background: AppColors.lightBackground,
  onBackground: AppColors.lightTextPrimary,
  outline: AppColors.lightBorder,
);

const darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: AppColors.darkPrimary,
  onPrimary: AppColors.darkBackground,
  secondary: AppColors.darkSecondary,
  onSecondary: AppColors.darkBackground,
  tertiary: AppColors.darkAccent,
  onTertiary: AppColors.darkBackground,
  error: AppColors.errorDark,
  onError: AppColors.darkBackground,
  surface: AppColors.darkSurface,
  onSurface: AppColors.darkTextPrimary,
  background: AppColors.darkBackground,
  onBackground: AppColors.darkTextPrimary,
  outline: AppColors.darkBorder,
);
```

---

#### Typography Theme

```dart
// lib/theme/text_theme.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextTheme createTextTheme(ColorScheme colorScheme) {
  final baseTextTheme = GoogleFonts.ralewayTextTheme();
  final loraTextStyle = GoogleFonts.lora();

  return baseTextTheme.copyWith(
    // Display (Lora - headings)
    displayLarge: loraTextStyle.copyWith(
      fontSize: 57,
      fontWeight: FontWeight.w700,
      color: colorScheme.onBackground,
      letterSpacing: -0.5,
    ),
    displayMedium: loraTextStyle.copyWith(
      fontSize: 45,
      fontWeight: FontWeight.w700,
      color: colorScheme.onBackground,
      letterSpacing: -0.5,
    ),
    displaySmall: loraTextStyle.copyWith(
      fontSize: 36,
      fontWeight: FontWeight.w600,
      color: colorScheme.onBackground,
      letterSpacing: -0.5,
    ),

    // Headlines (Lora - section headers)
    headlineLarge: loraTextStyle.copyWith(
      fontSize: 32,
      fontWeight: FontWeight.w600,
      color: colorScheme.onBackground,
      letterSpacing: -0.5,
    ),
    headlineMedium: loraTextStyle.copyWith(
      fontSize: 28,
      fontWeight: FontWeight.w500,
      color: colorScheme.onBackground,
    ),
    headlineSmall: loraTextStyle.copyWith(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: colorScheme.onBackground,
    ),

    // Titles (Raleway - card/list titles)
    titleLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w500,
      color: colorScheme.onSurface,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: colorScheme.onSurface,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: colorScheme.onSurface,
    ),

    // Body (Raleway - main content)
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: colorScheme.onSurface,
      height: 1.6,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: colorScheme.onSurface,
      height: 1.6,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: colorScheme.onSurface.withOpacity(0.7),
      height: 1.6,
    ),

    // Labels (Raleway - buttons, tabs)
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: colorScheme.onSurface,
      letterSpacing: 0.5,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: colorScheme.onSurface,
      letterSpacing: 0.5,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w600,
      color: colorScheme.onSurface,
      letterSpacing: 0.5,
    ),
  );
}
```

---

#### Complete Theme

```dart
// lib/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'color_schemes.dart';
import 'text_theme.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: lightColorScheme,
    textTheme: createTextTheme(lightColorScheme),
    
    // App Bar
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: createTextTheme(lightColorScheme).headlineSmall,
      iconTheme: IconThemeData(color: lightColorScheme.onBackground),
    ),

    // Cards
    cardTheme: CardTheme(
      color: lightColorScheme.surface,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.06),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: lightColorScheme.outline, width: 1),
      ),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: lightColorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(0, 48),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: lightColorScheme.primary,
        side: BorderSide(color: lightColorScheme.primary, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(0, 48),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: lightColorScheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: const Size(0, 40),
      ),
    ),

    // Input Fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: lightColorScheme.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: lightColorScheme.error, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),

    // Bottom Navigation Bar
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: lightColorScheme.surface,
      selectedItemColor: lightColorScheme.primary,
      unselectedItemColor: lightColorScheme.onSurface.withOpacity(0.6),
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: darkColorScheme,
    textTheme: createTextTheme(darkColorScheme),
    
    // App Bar
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: createTextTheme(darkColorScheme).headlineSmall,
      iconTheme: IconThemeData(color: darkColorScheme.onBackground),
    ),

    // Cards
    cardTheme: CardTheme(
      color: darkColorScheme.surface,
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: darkColorScheme.outline, width: 1),
      ),
    ),

    // Buttons (same structure as light)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: darkColorScheme.primary,
        foregroundColor: darkColorScheme.background,
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(0, 48),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Input Fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkColorScheme.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: darkColorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: darkColorScheme.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: darkColorScheme.primary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),

    // Bottom Navigation Bar
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: darkColorScheme.surface,
      selectedItemColor: darkColorScheme.primary,
      unselectedItemColor: darkColorScheme.onSurface.withOpacity(0.6),
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
  );
}
```

---

#### App Entry Point

```dart
// lib/main.dart

import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const SleepTrackerApp());
}

class SleepTrackerApp extends StatelessWidget {
  const SleepTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rise Sleep Tracker',
      
      // Theme configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Auto-switch based on system
      
      // Disable debug banner
      debugShowCheckedModeBanner: false,
      
      // Initial route
      home: const DashboardScreen(),
    );
  }
}
```

---

### Component Examples

#### Primary Button Component

```dart
// lib/components/primary_button.dart

import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isEnabled;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: isEnabled && !isLoading ? onPressed : null,
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(label),
                ],
              ),
      ),
    );
  }
}

// Usage
PrimaryButton(
  label: 'Save Sleep Entry',
  onPressed: () => _saveSleepData(),
  icon: Icons.save,
)
```

---

#### Sleep Debt Card Component

```dart
// lib/components/sleep_debt_card.dart

import 'package:flutter/material.dart';
import 'dart:math' as math;

class SleepDebtCard extends StatelessWidget {
  final double debtHours; // Negative = debt, Positive = surplus
  final int nightsToZero;

  const SleepDebtCard({
    super.key,
    required this.debtHours,
    required this. nightsToZero,
  });

  Color get _debtColor {
    if (debtHours.abs() < 0.5) {
      return const Color(0xFF10B981); // Success (balanced)
    } else if (debtHours < -1.0) {
      return const Color(0xFFEF4444); // Error (high debt)
    } else {
      return const Color(0xFFF59E0B); // Warning (medium debt)
    }
  }

  String get _debtText {
    final hours = debtHours.abs().floor();
    final minutes = ((debtHours.abs() - hours) * 60).round();
    final sign = debtHours < 0 ? '-' : '+';
    return '$sign${hours}h ${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              'Sleep Debt',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            
            // Circular Gauge
            SizedBox(
              height: 200,
              width: 200,
              child: CustomPaint(
                painter: DebtGaugePainter(
                  debtHours: debtHours,
                  color: _debtColor,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _debtText,
                        style: theme.textTheme.displaySmall?.copyWith(
                          color: _debtColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        debtHours < 0 ? 'debt' : 'surplus',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            if (nightsToZero > 0)
              Text(
                '$nightsToZero good night${nightsToZero > 1 ? 's' : ''} to zero',
                style: theme.textTheme.bodyLarge,
              ),
          ],
        ),
      ),
    );
  }
}

class DebtGaugePainter extends CustomPainter {
  final double debtHours;
  final Color color;

  DebtGaugePainter({
    required this.debtHours,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    // Background circle
    final backgroundPaint = Paint()
      ..color = color.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    // Map debt hours to angle (-3h to +3h → -180° to +180°)
    final normalizedDebt = debtHours.clamp(-3.0, 3.0);
    final sweepAngle = (normalizedDebt / 3.0) * math.pi;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2, // Start at top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(DebtGaugePainter oldDelegate) {
    return oldDelegate.debtHours != debtHours || oldDelegate.color != color;
  }
}
```

---

#### Sleep Chart Component

```dart
// lib/components/sleep_chart.dart

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

enum SleepStage { deep, light, rem, awake }

class SleepDataPoint {
  final DateTime time;
  final SleepStage stage;

  SleepDataPoint(this.time, this.stage);
}

class SleepChart extends StatelessWidget {
  final List<SleepDataPoint> data;
  final DateTime bedtime;
  final DateTime wakeTime;

  const SleepChart({
    super.key,
    required this.data,
    required this.bedtime,
    required this.wakeTime,
  });

  Color _getStageColor(SleepStage stage) {
    switch (stage) {
      case SleepStage.deep:
        return const Color(0xFF059669); // Accent Green
      case SleepStage.light:
        return const Color(0xFF22D3EE); // Secondary Cyan
      case SleepStage.rem:
        return const Color(0xFF3B82F6); // Info Blue
      case SleepStage.awake:
        return const Color(0xFFF97316); // CTA Orange
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sleep Timeline',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  // Chart configuration here
                  // (Simplified - full implementation would use fl_chart properly)
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Legend
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _buildLegendItem('Deep', _getStageColor(SleepStage.deep)),
                _buildLegendItem('Light', _getStageColor(SleepStage.light)),
                _buildLegendItem('REM', _getStageColor(SleepStage.rem)),
                _buildLegendItem('Awake', _getStageColor(SleepStage.awake)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
```

---

### Responsive Utilities

```dart
// lib/utils/responsive.dart

import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1200;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static double getWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double getHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // Responsive padding
  static EdgeInsets pagePadding(BuildContext context) {
    if (isMobile(context)) {
      return const EdgeInsets.all(16);
    } else if (isTablet(context)) {
      return const EdgeInsets.all(24);
    } else {
      return const EdgeInsets.all(32);
    }
  }

  // Responsive font size
  static double fontSize(BuildContext context, double mobileSize) {
    if (isMobile(context)) {
      return mobileSize;
    } else if (isTablet(context)) {
      return mobileSize * 1.1;
    } else {
      return mobileSize * 1.2;
    }
  }
}
```

---

## Design Tokens Export

```yaml
# design_tokens.yaml (for design tools)

colors:
  light:
    primary: "#0891B2"
    secondary: "#22D3EE"
    accent: "#059669"
    cta: "#F97316"
    background: "#FAFBFC"
    surface: "#FFFFFF"
    text-primary: "#0F172A"
    text-secondary: "#475569"
    border: "#E2E8F0"
  
  dark:
    primary: "#22D3EE"
    secondary: "#60A5FA"
    accent: "#34D399"
    cta: "#FB923C"
    background: "#0F172A"
    surface: "#1E293B"
    text-primary: "#F8FAFC"
    text-secondary: "#CBD5E1"
    border: "#334155"

typography:
  fonts:
    heading: "Lora"
    body: "Raleway"
  
  scale:
    display-large: 57px
    display-medium: 45px
    display-small: 36px
    headline-large: 32px
    headline-medium: 28px
    headline-small: 24px
    title-large: 22px
    body-large: 16px
    body-medium: 14px
    label-large: 14px

spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  xxl: 48px

border-radius:
  small: 8px
  medium: 12px
  large: 16px
  xlarge: 20px
  round: 999px

elevation:
  level-0: 0dp
  level-1: 1dp
  level-2: 2dp
  level-3: 4dp
  level-4: 8dp
```

---

## Next Steps

### Phase 1: Design Validation (Week 1)
1. Generate prototypes in Stitch using provided prompts
2. User testing with 5-10 target users (show mockups)
3. Iterate on feedback (colors too bright? Layouts confusing?)
4. Finalize design specifications

### Phase 2: Design System Implementation (Week 2)
1. Set up Flutter project with theme configuration
2. Implement reusable component library
3. Create design system documentation (Storybook/Widgetbook)
4. Build sample screens to validate theme

### Phase 3: Screen Development (Weeks 3-8)
1. Onboarding screens (Week 3)
2. Dashboard + Sleep Log (Week 4)
3. History + Charts (Week 5)
4. Insights + Recommendations (Week 6)
5. Settings + Profile (Week 7)
6. Polish + Animations (Week 8)

---

## Design Resources

### Assets Needed
- **App Icon:** 1024x1024px, rounded square, Sleep/Moon theme
- **Splash Screen:** Minimalist logo + app name
- **Illustrations:** Onboarding (3 screens), empty states (3-4)
- **Icons:** Custom icons for sleep stages, energy levels (if not using Material)

### Design Tools
- **Stitch:** UI prototyping (https://stitch.new)
- **Figma:** Collaborative design (optional)
- **Google Fonts:** Lora + Raleway
- **Contrast Checker:** WebAIM (accessibility validation)
- **Flutter Widgetbook:** Component preview library

### References
- **Rise Sleep Tracker:** App Store screenshots (inspiration)
- **Material Design 3:** Component guidelines
- **WCAG 2.1:** Accessibility standards

---

## Changelog

**Version 1.0 - January 2025**
- Initial design system created
- Light and dark mode color palettes defined
- Typography system established (Lora + Raleway)
- Component library specified
- Screen layouts documented
- Stitch prompts for rapid prototyping
- Flutter implementation guide
- Accessibility checklist included

---

**Last Updated:** January 2025  
**Next Review:** After Phase 1 validation with users  
**Status:** Ready for prototype generation and user testing
