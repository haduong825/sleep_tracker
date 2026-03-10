# Phase 6: Polish & Launch Preparation

## Goal
Complete audio library (sleep sounds + meditation), achieve 80% test coverage, build widgets, optimize performance, and submit to app stores.

## Tasks

- [ ] **Build sleep sounds player**  
  Create `lib/features/audio_library/presentation/sounds_player.dart`  
  Add 10+ sounds (rain, ocean, white/pink/brown noise, forest, fireplace)  
  Implement timer (15/30/60 min, all night), fade out, mix sounds  
  → Verify: Can play ocean sound with 30-min timer, volume fades out

- [ ] **Add meditation guides**  
  Create 5 audio guides (5-min body scan, 10-min relaxation, 4-7-8 breathing, box breathing)  
  Implement audio player with progress bar and background playback  
  → Verify: Can play 5-min body scan meditation, continues in background

- [ ] **Create home screen widgets**  
  Build iOS/Android widgets in 3 sizes (small: debt, medium: debt + energy, large: debt + energy graph)  
  Implement widget refresh logic  
  → Verify: Widgets update every 15 minutes, show live sleep debt and energy data

- [ ] **Achieve 80% test coverage**  
  Run `flutter test --coverage`  
  Add missing tests for domain/data layers  
  → Verify: `genhtml coverage/lcov.info` shows ≥ 80% overall coverage

- [ ] **Run accessibility audit**  
  Use `accessibility_checker.py` or Accessibility Scanner  
  Fix WCAG 2.1 AA violations (color contrast, touch targets, labels)  
  → Verify: All screens pass WCAG AA, screen reader navigates successfully

- [ ] **Optimize performance**  
  Profile with Flutter DevTools, lazy load images, cache network requests  
  → Verify: App startup < 3 seconds, 60 FPS on scrolling, no jank

- [ ] **Prepare app store assets**  
  Create 6.7", 6.5", 5.5" screenshots (iOS), multiple densities (Android)  
  Write app description, privacy policy, terms of service  
  Create app preview video (optional)  
  → Verify: All assets ready in `app_store_assets/` folder

- [ ] **Submit to app stores**  
  iOS: Upload via Xcode → App Store Connect  
  Android: Build app bundle → Google Play Console  
  → Verify: Apps submitted for review, status = "Waiting for Review"

## Done When

- [ ] Audio library complete: 10+ sleep sounds, 5 meditation guides, background playback working
- [ ] iOS/Android widgets deployed (small, medium, large)
- [ ] Test coverage ≥ 80% (domain ≥ 90%)
- [ ] Accessibility audit passed (WCAG 2.1 AA)
- [ ] Performance optimized (< 3s startup, 60 FPS)
- [ ] App submitted to iOS App Store and Google Play Store
- [ ] Privacy policy, terms of service, support documentation published

## Notes

**Timeline:** Weeks 21-26 (August 2026)  
**Audio Content:** Source from freesound.org, epidemic sound (licensed), or create custom  
**Widgets:** Use flutter_widgetkit (iOS), home_widget (Android)  
**Testing Tools:** flutter test --coverage, Flutter DevTools, Accessibility Scanner  
**App Store Review:** iOS 5-7 days, Android 2-3 days (plan submission early)  
**Dependencies:** just_audio (0.9.0), audio_service (0.18.0), home_widget (0.4.0)
