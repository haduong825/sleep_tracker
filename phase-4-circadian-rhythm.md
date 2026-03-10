# Phase 4: Circadian Rhythm & Energy

## Goal
Implement chronotype detection, energy curve generation, and build interactive energy dashboard with activity suggestions.

## Tasks

- [ ] **Create chronotype detector**  
  Create `lib/features/energy/domain/usecases/detect_chronotype.dart`  
  Analyze average bedtime from logs: ≤ 22:00 = earlyBird, ≥ 24:00 = nightOwl, else neutral  
  → Verify: Unit test: 3 logs with bedtime 21:30 returns Chronotype.earlyBird

- [ ] **Implement energy curve generator**  
  Create `lib/features/energy/domain/entities/circadian_rhythm.dart`  
  Method generateEnergyCurve() returns 7 EnergyPoints (wake+1h to wake+15h)  
  → Verify: User wakes at 7am → curve has points at 8am (80%), 9am (90%), 11am (70%), etc.

- [ ] **Build energy dashboard screen**  
  Create `lib/features/energy/presentation/energy_dashboard.dart`  
  Hero section: "Your Energy Right Now ⚡ 75%" + next peak/dip countdown  
  → Verify: Shows current energy % based on time of day

- [ ] **Add 24-hour energy graph**  
  Use fl_chart with custom LineChart  
  Gradient colors: green (high) → yellow (moderate) → red (low)  
  Current time vertical marker  
  → Verify: Smooth curve displays for 24 hours, current time marked

- [ ] **Implement activity suggestions**  
  Based on current energy level, show 3-4 suggestions  
  High (>75%): "🎯 Focus on deep work", "💬 Important meetings"  
  Low (<40%): "😴 Avoid napping (wait 4h)", "🚶 Light walk"  
  → Verify: 9am (high energy) shows focus work suggestions, 3pm (low) shows avoid napping

- [ ] **Add swipe for tomorrow's prediction**  
  Implement PageView to swipe between today/tomorrow curves  
  → Verify: Swipe left shows tomorrow's predicted energy curve

## Done When

- [ ] Chronotype detects after 7+ sleep logs (earlyBird/neutral/nightOwl)
- [ ] Energy curve generates daily based on wake time
- [ ] Dashboard displays current energy percentage with visual indicator
- [ ] 24-hour graph shows smooth energy curve with gradient colors
- [ ] Next peak/dip countdown updates every minute
- [ ] Activity suggestions change based on current energy level
- [ ] Can swipe to see tomorrow's predicted curve

## Notes

**Timeline:** Weeks 13-16 (June 2026)  
**Algorithm Reference:** ROADMAP lines 400-500 (CircadianRhythm class example)  
**UI Design:** Custom painter for smooth curve (not bar chart), animations for screen transitions  
**Testing:** Unit tests for detectChronotype(), generateEnergyCurve(); widget tests for dashboard layout  
**Dependencies:** fl_chart (0.66.0)
