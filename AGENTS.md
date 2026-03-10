# Agent Rules — Rise Sleep Tracker

> This file governs all AI agent behavior in this repository.  
> Read this file in full before touching any code or documentation.

---

## 1. Project Identity

| Key | Value |
|-----|-------|
| **App** | Rise Sleep Tracker Clone |
| **Platform** | Flutter (iOS + Android) |
| **Backend** | Supabase (PostgreSQL + Auth + Storage) |
| **Local DB** | SQLite via `sqflite` |
| **State** | Riverpod 2.x with code generation |
| **Navigation** | `go_router` |
| **Start Date** | March 1, 2026 |
| **Current Phase** | Phase 1 — Foundation & Setup |

Reference documents (read before working in any domain):
- [PROJECT_OVERVIEW.md](PROJECT_OVERVIEW.md) — goals, features, business model
- [TECHNICAL_ARCHITECTURE.md](TECHNICAL_ARCHITECTURE.md) — system design, patterns
- [FEATURE_SPECIFICATIONS.md](FEATURE_SPECIFICATIONS.md) — detailed feature requirements
- [ROADMAP.md](ROADMAP.md) — phase-by-phase delivery plan
- [API_DESIGN.md](API_DESIGN.md) — Supabase schema, RLS, REST contracts
- [UI_UX_DESIGN.md](UI_UX_DESIGN.md) — design system, color tokens, screen flows
- [PROJECT_STATUS.md](PROJECT_STATUS.md) — current implementation status (**always check this first**)

---

## 2. Prime Directives

1. **Check PROJECT_STATUS.md before starting any task** — never duplicate work already done.
2. **Update PROJECT_STATUS.md after any meaningful change** — mark tasks complete, add blockers.
3. **Never break Clean Architecture layer boundaries** — see §4.
4. **Never commit secrets, API keys, or `.env` values** to any file.
5. **Run `flutter analyze` before declaring any task done** — zero lint warnings required.
6. **Use "Phase" terminology everywhere** — never write "Month 1", always "Phase 1".
7. **Follow the Roadmap phase order** — do not implement Phase 3 features while Phase 1 is incomplete.

---

## 3. Repository Layout

```
sleep_tracker/
├── lib/
│   ├── main.dart                   # Entry point — minimal bootstrap only
│   ├── app.dart                    # MaterialApp + ProviderScope setup
│   ├── core/                       # Shared infrastructure (no feature logic)
│   │   ├── domain/                 # Pure Dart: entities, use-case base, repo interfaces
│   │   │   ├── entities/
│   │   │   ├── repositories/       # Abstract classes only
│   │   │   └── usecases/           # UseCase<Input, Output> base + implementations
│   │   ├── data/                   # Implementations: repos, DTOs, data sources
│   │   │   ├── datasources/
│   │   │   │   ├── local/          # SQLite (sqflite)
│   │   │   │   └── remote/         # Supabase
│   │   │   ├── dtos/               # JSON-serializable transport objects
│   │   │   ├── mappers/            # DTO ↔ Entity conversion
│   │   │   └── repositories/       # Concrete implementations
│   │   ├── providers/              # Global Riverpod providers (DI wiring)
│   │   ├── router/                 # go_router configuration
│   │   ├── theme/                  # AppTheme, color tokens, typography
│   │   └── utils/                  # Extensions, formatters, constants
│   ├── features/                   # One folder per bounded context
│   │   └── <feature>/
│   │       ├── domain/             # Feature-specific entities/use cases (if any)
│   │       ├── data/               # Feature-specific data layer (if any)
│   │       └── presentation/
│   │           ├── screens/        # Full-page widgets
│   │           ├── widgets/        # Reusable sub-widgets for this feature
│   │           └── controllers/    # Riverpod controllers (AsyncNotifier)
│   ├── components/                 # App-wide shared UI components
│   │   ├── buttons/
│   │   ├── cards/
│   │   └── inputs/
│   ├── services/                   # Cross-cutting services (sync, notifications)
│   └── theme/                      # (alias — use core/theme instead)
├── test/
│   ├── unit/                       # Domain + data layer tests (no Flutter)
│   ├── widget/                     # Widget tests (flutter_test)
│   └── integration/                # Full-stack integration tests
├── AGENTS.md                       # ← this file
├── ROADMAP.md
├── PROJECT_STATUS.md
└── phase-1-foundation.md … phase-6-polish-launch.md
```

**Rules:**
- Every new feature lives in `lib/features/<feature_name>/`.
- Shared widgets used by 2+ features go in `lib/components/`.
- `lib/core/domain/` is **pure Dart** — no `flutter` imports, no external packages except `dartz`.
- `main.dart` only calls `runApp()`. All setup goes in `app.dart`.

---

## 4. Architecture Rules

### 4.1 Clean Architecture — Layer Boundaries

```
Presentation  →  Domain  ←  Data
                  ↑
             (no Flutter,
              no Supabase,
              no SQLite)
```

| Layer | May import | May NOT import |
|-------|-----------|----------------|
| `domain/` | `dartz`, `equatable`, pure Dart | `flutter`, `supabase`, `sqflite`, `dio`, any feature |
| `data/` | `domain/`, `supabase_flutter`, `sqflite`, `dio`, `freezed` | `flutter` widgets, Riverpod UI providers |
| `presentation/` | `domain/`, `core/providers/`, `go_router`, `flutter`, Riverpod | Direct `data/` imports — go through providers only |

**Violation examples (forbidden):**
```dart
// ❌ Domain importing Flutter
import 'package:flutter/material.dart';

// ❌ Screen directly instantiating a repository
final repo = SleepLogRepositoryImpl(localDataSource, remoteDataSource);

// ❌ Data layer importing a screen
import '../presentation/screens/sleep_log_screen.dart';
```

### 4.2 Repository Pattern

Every data access goes through a repository interface in `core/domain/repositories/`:

```dart
// ✅ Correct
abstract class SleepLogRepository {
  Future<Either<Failure, SleepLog>> createSleepLog(SleepLog log);
  Future<Either<Failure, List<SleepLog>>> getSleepLogs(String userId);
  Future<Either<Failure, Unit>> deleteSleepLog(String id);
}
```

Concrete implementations in `core/data/repositories/` implement this interface.  
Screens/controllers **never** reference the concrete class — only the abstract interface via Riverpod.

### 4.3 Use Cases

One public method per use case. Always returns `Either<Failure, T>` (from `dartz`).

```dart
// lib/core/domain/usecases/create_sleep_log.dart
class CreateSleepLog {
  final SleepLogRepository repository;
  const CreateSleepLog(this.repository);

  Future<Either<Failure, SleepLog>> execute(CreateSleepLogParams params) {
    return repository.createSleepLog(params.toEntity());
  }
}
```

Never put business logic inside controllers or screens.

---

## 5. Dart & Flutter Code Conventions

### 5.1 Naming

| Symbol | Convention | Example |
|--------|-----------|---------|
| Files | `snake_case` | `sleep_log_screen.dart` |
| Classes | `PascalCase` | `SleepLogController` |
| Variables & functions | `camelCase` | `sleepDuration`, `calculateDebt()` |
| Constants | `camelCase` (Dart idiom) | `defaultSleepGoal` |
| Riverpod providers | `camelCase + Provider` suffix (generated) | `sleepLogControllerProvider` |
| Route names | `kebab-case` string constants | `'/sleep-log/create'` |
| Test files | Mirror source path + `_test` suffix | `sleep_log_test.dart` |

### 5.2 File Length

- **Screens**: ≤ 300 lines — extract sub-widgets aggressively
- **Controllers**: ≤ 150 lines — split responsibilities if larger
- **Entities / DTOs**: ≤ 100 lines
- **Use Cases**: ≤ 60 lines per class

### 5.3 Widget Structure

Always use `ConsumerWidget` (not `StatelessWidget`) when reading Riverpod state.  
Use `HookConsumerWidget` (from `flutter_hooks` + `hooks_riverpod`) for local state.  
Never use `StatefulWidget` in feature screens — use hooks instead.

```dart
// ✅ Preferred
class SleepLogScreen extends ConsumerWidget {
  const SleepLogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(sleepLogControllerProvider);
    return state.when(
      data: (data) => _SleepLogForm(data: data),
      loading: () => const AppLoadingIndicator(),
      error: (e, _) => AppErrorView(error: e),
    );
  }
}

// ✅ With local state
class SleepTimePicker extends HookConsumerWidget {
  const SleepTimePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTime = useState<DateTime>(DateTime.now());
    // ...
  }
}
```

### 5.4 State Management (Riverpod)

- **Always use code generation** (`@riverpod` annotation + `build_runner`).
- Controllers extend `AsyncNotifier<T>` or `Notifier<T>` — never raw `StateNotifier`.
- `ref.watch` in `build()` only. Use `ref.read` in event handlers.
- Never call `ref.watch` inside a callback or conditional.

```dart
// ✅ Controller template
@riverpod
class SleepLogController extends _$SleepLogController {
  @override
  Future<SleepLogState> build() async {
    return SleepLogState.initial();
  }

  Future<void> submit(SleepLogInput input) async {
    state = const AsyncValue.loading();
    final result = await ref.read(createSleepLogProvider).execute(
      CreateSleepLogParams(input: input),
    );
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (log) => AsyncValue.data(SleepLogState.created(log)),
    );
  }
}
```

### 5.5 Error Handling

- Domain layer returns `Either<Failure, T>` — never throws raw exceptions.
- Define failure types in `core/domain/failures/`:
  - `NetworkFailure` — timeout, no connection
  - `ServerFailure` — 4xx/5xx from Supabase
  - `CacheFailure` — SQLite error
  - `ValidationFailure` — invalid domain input
  - `AuthFailure` — unauthenticated / unauthorized
- Controllers unwrap `Either` with `.fold()`, never with `.getOrElse()` that swallows errors.
- **Never** use bare `try/catch` in domain or data layers without re-wrapping in a `Failure`.

### 5.6 Async Patterns

```dart
// ✅ Use async/await throughout
Future<Either<Failure, T>> fetchData() async {
  try {
    final result = await remoteSource.fetch();
    return Right(result.toEntity());
  } on SocketException {
    return const Left(NetworkFailure());
  } on PostgrestException catch (e) {
    return Left(ServerFailure(message: e.message));
  }
}

// ❌ Never mix then/catchError with async/await
```

### 5.7 Immutability

- All entities and DTOs use `@freezed` for immutability and `copyWith`.
- Never mutate entity fields directly.

```dart
// ✅
@freezed
class SleepLog with _$SleepLog {
  const factory SleepLog({
    required String id,
    required String userId,
    required DateTime bedTime,
    required DateTime wakeTime,
    required double hoursSlept,
    DateTime? createdAt,
  }) = _SleepLog;
}

// Usage
final updated = log.copyWith(hoursSlept: 7.5);
```

### 5.8 Imports

Order imports in this sequence, separated by blank lines:
1. `dart:` packages
2. `package:flutter/`
3. Third-party packages (`package:riverpod/`, `package:go_router/`, etc.)
4. Internal packages (`package:sleep_tracker/`)

Use relative imports **only within the same feature folder**.  
Use absolute `package:sleep_tracker/` imports for cross-feature references.

---

## 6. Supabase & Database Conventions

### 6.1 Table Naming

- Tables: `snake_case`, plural — `sleep_logs`, `user_profiles`
- Columns: `snake_case` — `bed_time`, `wake_time`, `created_at`
- Every table has: `id uuid PRIMARY KEY DEFAULT gen_random_uuid()`, `user_id uuid REFERENCES auth.users`, `created_at`, `updated_at`

### 6.2 Row-Level Security

Every table **must** have RLS enabled.  
Standard policy template:
```sql
-- Users can only access their own rows
CREATE POLICY "users_own_data" ON sleep_logs
  USING (user_id = auth.uid());
```

Never query Supabase without RLS enabled — confirm in API_DESIGN.md.

### 6.3 DTOs

DTOs mirror the Supabase JSON response exactly (snake_case fields).  
Mappers convert DTO ↔ Entity and live in `core/data/mappers/`.

```dart
@freezed
class SleepLogDto with _$SleepLogDto {
  const factory SleepLogDto({
    required String id,
    required String user_id,         // snake_case matches Supabase column
    required String bed_time,
    required String wake_time,
  }) = _SleepLogDto;

  factory SleepLogDto.fromJson(Map<String, dynamic> json) =>
      _$SleepLogDtoFromJson(json);
}
```

### 6.4 Offline-First

All write operations **must** persist to SQLite first, then sync to Supabase.  
A `SyncService` in `lib/services/sync_service.dart` manages the sync queue.  
Read operations check local cache first; remote fetch is a background refresh.

---

## 7. Navigation

Route constants live in `lib/core/router/app_routes.dart`:

```dart
// ✅
class AppRoutes {
  static const home = '/';
  static const sleepLog = '/sleep-log';
  static const sleepLogCreate = '/sleep-log/create';
  static const insights = '/insights';
  static const settings = '/settings';
}
```

Use `context.go()` / `context.push()` from `go_router` — never `Navigator.push()` directly.  
Guard authenticated routes with a `redirect` in the `GoRouter` configuration.

---

## 8. Design & Theming

The full design system is in [UI_UX_DESIGN.md](UI_UX_DESIGN.md).

**Color tokens** (never use raw hex values in widget code):
```dart
// ✅
Container(color: AppColors.primaryNavy)

// ❌
Container(color: Color(0xFF1A1F3A))
```

All color, typography, and spacing constants live in `lib/core/theme/`.  
`AppTheme.darkTheme` is the **primary theme** (dark-first design).  
`AppTheme.lightTheme` is secondary.

Screen layout rules:
- Bottom padding: `16px` minimum above system nav bar
- Card border radius: `16px`
- Standard horizontal padding: `24px`
- Minimum tap target: `48×48px`

---

## 9. Code Generation

When adding or modifying any `@freezed`, `@riverpod`, or `@JsonSerializable` class, run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Generated files (`*.freezed.dart`, `*.g.dart`) are committed to version control.  
Never manually edit generated files.

---

## 10. Testing Requirements

| Layer | Test type | Minimum coverage target |
|-------|-----------|------------------------|
| `domain/` entities & use cases | Unit tests | 90% |
| `data/` repositories & mappers | Unit tests + mocks | 80% |
| `presentation/` controllers | Widget tests | 70% |
| Critical user flows | Integration tests | Key paths only |

Test file location mirrors source:
```
lib/features/sleep_log/presentation/controllers/sleep_log_controller.dart
test/features/sleep_log/presentation/controllers/sleep_log_controller_test.dart
```

Use `mocktail` for mocking.  
Every test file starts with a descriptive `group()` block.  
Test names follow: `"should <expected> when <condition>"`.

```dart
group('SleepLogController', () {
  test('should emit created state when use case succeeds', () async { ... });
  test('should emit error state when use case returns failure', () async { ... });
});
```

---

## 11. Git & Commit Conventions

Follow **Conventional Commits**:

```
<type>(<scope>): <short summary>

[optional body]
```

| Type | Use for |
|------|---------|
| `feat` | New feature |
| `fix` | Bug fix |
| `refactor` | Restructuring without behavior change |
| `test` | Adding or updating tests |
| `docs` | Documentation only |
| `chore` | Build scripts, dependencies, tooling |
| `style` | Formatting, no logic change |

**Scope** = feature or layer name: `sleep-log`, `auth`, `domain`, `supabase`, `theme`.

Examples:
```
feat(sleep-log): add create sleep log use case
fix(auth): handle expired session token on startup
docs(roadmap): update Phase 1 completion status
chore(deps): upgrade supabase_flutter to 2.1.0
```

Branch names: `feat/<scope>`, `fix/<scope>`, `chore/<scope>`.  
`main` branch is always deployable. Feature branches merge via PR only.

---

## 12. Phase Tracking

The project uses **phases** (not months) as delivery units.

| Phase file | Status |
|------------|--------|
| [phase-1-foundation.md](phase-1-foundation.md) | 🟡 In Progress |
| [phase-2-sleep-tracking.md](phase-2-sleep-tracking.md) | ⬜ Not Started |
| [phase-3-ai-algorithms.md](phase-3-ai-algorithms.md) | ⬜ Not Started |
| [phase-4-circadian-rhythm.md](phase-4-circadian-rhythm.md) | ⬜ Not Started |
| [phase-5-recommendations.md](phase-5-recommendations.md) | ⬜ Not Started |
| [phase-6-polish-launch.md](phase-6-polish-launch.md) | ⬜ Not Started |

**Agent task workflow:**
1. Open [PROJECT_STATUS.md](PROJECT_STATUS.md) — find first unchecked task.
2. Read the relevant phase file for context.
3. Implement the task.
4. Run `flutter analyze` — fix all warnings.
5. Run relevant tests — fix failures.
6. Check off the task in [PROJECT_STATUS.md](PROJECT_STATUS.md).
7. Commit with conventional commit message.

---

## 13. What Agents Must NOT Do

- ❌ Skip reading `PROJECT_STATUS.md` before starting.
- ❌ Implement features from a future phase while the current phase has open items.
- ❌ Add new `pubspec.yaml` dependencies without documenting the reason in the PR body.
- ❌ Remove or rename existing database tables without a migration file.
- ❌ Use `setState` in any feature screen — use Riverpod.
- ❌ Write hardcoded strings for UI labels — use `AppStrings` constants (or `l10n` when added).
- ❌ Suppress lint warnings with `// ignore:` without a comment explaining why.
- ❌ Use `print()` — use `debugPrint()` in development, proper logging in production.
- ❌ Commit `.env`, `google-services.json`, or any file containing secrets.
- ❌ Rename "Phase" back to "Month" anywhere in code or docs.
- ❌ Create new documentation `.md` files without updating the doc list in `PROJECT_OVERVIEW.md`.

---

## 14. Quick Reference

```bash
# Run the app
flutter run

# Analyze (must be clean before any task is marked done)
flutter analyze

# Generate code (after adding/changing freezed/riverpod annotations)
flutter pub run build_runner build --delete-conflicting-outputs

# Run tests
flutter test

# Run tests with coverage
flutter test --coverage

# Format all Dart files
dart format lib/ test/
```
