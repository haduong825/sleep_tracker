# Phase 2: Sleep Tracking & Basic Features

## Goal
Implement fully functional sleep logging with history view, calendar visualization, settings, and offline sync.

## Tasks

- [ ] **Build sleep entry screen**  
  Create `lib/features/sleep_log/presentation/sleep_entry_screen.dart` with time pickers for bedtime/waketime  
  Add quality rating (1-5 stars) and notes TextField  
  → Verify: Can select times, rate sleep, add notes, press "Save"

- [ ] **Implement CreateSleepLog use case**  
  Create `lib/features/sleep_log/domain/usecases/create_sleep_log.dart`  
  Save to local SQLite + queue for Supabase sync  
  → Verify: New log appears in local DB, syncs to Supabase when online

- [ ] **Build sleep history screen**  
  Create `lib/features/sleep_log/presentation/history_screen.dart` with ListView of past logs  
  Add `table_calendar` package for calendar view  
  → Verify: Past 30 days visible, tapping date shows that day's log

- [ ] **Add edit/delete functionality**  
  Implement UpdateSleepLog and DeleteSleepLog use cases  
  Add edit/delete buttons on log tiles  
  → Verify: Can modify yesterday's log, changes persist after restart

- [ ] **Create settings screen**  
  Create `lib/features/settings/presentation/settings_screen.dart`  
  Add theme toggle (light/dark), notification preferences, profile editing  
  → Verify: Theme persists after app restart, stored in shared_preferences

- [ ] **Implement background sync**  
  Create `lib/services/sync/sync_service.dart` with retry logic  
  Use WorkManager for periodic sync  
  → Verify: Create log offline → airplane mode off → wifi on → log syncs within 30 seconds

- [ ] **Add CSV export**  
  Create export function in settings  
  Generate CSV from all sleep logs  
  → Verify: Tap "Export Data" → share dialog → CSV file with all logs

## Done When

- [ ] User can log sleep (bed time, wake time, quality 1-5, notes)
- [ ] History screen shows all past logs in list and calendar views
- [ ] Can edit and delete past sleep logs
- [ ] Offline sync works: create logs offline → sync automatically when internet returns
- [ ] Settings functional: theme (light/dark), notifications, profile editing
- [ ] Can export all sleep data to CSV file

## Notes

**Timeline:** Weeks 5-8 (April 2026)  
**Testing:** Unit tests for CreateSleepLog/UpdateSleepLog/DeleteSleepLog use cases, widget tests for sleep entry time picker  
**Dependencies:** table_calendar (3.0.0), workmanager (0.5.0), share_plus (7.0.0)  
**Sync Strategy:** SQLite local cache + background sync to Supabase with exponential backoff retry
