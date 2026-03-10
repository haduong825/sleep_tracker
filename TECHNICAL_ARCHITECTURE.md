# Technical Architecture - Rise Sleep Tracker Clone

**Version:** 1.0  
**Date:** February 27, 2026  
**Status:** Planning Phase  

---

## Table of Contents

1. [Architecture Overview](#architecture-overview)
2. [Architecture Pattern Selection](#architecture-pattern-selection)
3. [System Architecture](#system-architecture)
4. [State Management Strategy](#state-management-strategy)
5. [Data Flow Architecture](#data-flow-architecture)
6. [Flutter Project Structure](#flutter-project-structure)
7. [Supabase Backend Architecture](#supabase-backend-architecture)
8. [Offline-First Architecture](#offline-first-architecture)
9. [Security Architecture](#security-architecture)
10. [Performance Architecture](#performance-architecture)
11. [Testing Architecture](#testing-architecture)
12. [Deployment Architecture](#deployment-architecture)

---

## Architecture Overview

### System Context

```
┌─────────────────────────────────────────────────────────────┐
│                     Rise Sleep Tracker                      │
│                                                             │
│  ┌─────────────┐         ┌──────────────┐                 │
│  │   Flutter   │◄────────┤   Supabase   │                 │
│  │  Mobile App │  HTTPS  │   Backend    │                 │
│  │ (iOS/Android)│────────►│  (PostgreSQL)│                 │
│  └─────────────┘         └──────────────┘                 │
│         │                        │                         │
│         │                        │                         │
│  ┌──────▼──────┐         ┌──────▼────────┐               │
│  │   SQLite    │         │  Auth Service│               │
│  │ Local Cache │         │  Storage Bucket│              │
│  └─────────────┘         └───────────────┘               │
│                                                            │
└────────────────────────────────────────────────────────────┘

External Services:
- Apple Health Kit (Phase 2)
- Google Fit (Phase 2)
- Push Notifications (FCM/APNS)
```

### Key Architectural Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| **Architecture Pattern** | Clean Architecture + Feature-First | Testability, maintainability, clear separation of concerns |
| **State Management** | Riverpod 2.x | Type-safe, testable, compile-time DI, modern best practices |
| **Local Database** | SQLite (sqflite) | Proven, fast, zero-config, excellent offline support |
| **Backend** | Supabase (PostgreSQL) | Managed, real-time sync, built-in auth, row-level security |
| **Navigation** | go_router | Declarative routing, deep linking, type-safe navigation |
| **HTTP Client** | Dio | Interceptors, timeout handling, better error management |
| **Charts** | fl_chart | Pure Dart, customizable, good performance |
| **Async Patterns** | async/await + Futures | Standard Dart patterns, clean error handling |

---

## Architecture Pattern Selection

### Clean Architecture (Modified for Flutter)

We adopt **Clean Architecture** with a **Feature-First** folder structure for optimal maintainability.

#### Layer Responsibilities

```
┌───────────────────────────────────────────────────────┐
│                    Presentation Layer                 │
│  (UI, Widgets, State Management - Riverpod Providers)│
│                         ▲                             │
└─────────────────────────┼─────────────────────────────┘
                          │
┌─────────────────────────┼─────────────────────────────┐
│                    Domain Layer                       │
│   (Entities, Use Cases, Repository Interfaces)        │
│                         ▲                             │
└─────────────────────────┼─────────────────────────────┘
                          │
┌─────────────────────────┼─────────────────────────────┐
│                     Data Layer                        │
│  (Repository Implementations, Data Sources, DTOs)     │
└───────────────────────────────────────────────────────┘
```

#### Dependency Rules

1. **Domain Layer** has NO dependencies (pure Dart)
2. **Presentation Layer** depends on Domain only
3. **Data Layer** depends on Domain only
4. Dependencies point **INWARD** (toward Domain)

#### Why Clean Architecture?

✅ **Testability**: Domain logic testable without Flutter framework  
✅ **Maintainability**: Clear separation allows isolated changes  
✅ **Scalability**: Easy to add features without touching existing code  
✅ **Technology Independence**: Swap database/framework without touching domain  
✅ **Team Productivity**: Multiple developers work on different layers simultaneously  

---

## System Architecture

### High-Level Components

```
┌─────────────────────────────────────────────────────────────┐
│                      Flutter Application                    │
│                                                             │
│  ┌────────────────────────────────────────────────────┐    │
│  │              Presentation Layer                    │    │
│  │                                                    │    │
│  │  ┌──────────────┐  ┌──────────────┐              │    │
│  │  │   Screens    │  │   Widgets    │              │    │
│  │  └──────────────┘  └──────────────┘              │    │
│  │                                                    │    │
│  │  ┌──────────────┐  ┌──────────────┐              │    │
│  │  │ Controllers  │  │   Providers  │              │    │
│  │  │  (Riverpod)  │  │  (Riverpod)  │              │    │
│  │  └──────────────┘  └──────────────┘              │    │
│  └────────────────────────────────────────────────────┘    │
│                           │                                │
│  ┌────────────────────────▼───────────────────────────┐    │
│  │               Domain Layer                         │    │
│  │                                                    │    │
│  │  ┌──────────────┐  ┌──────────────┐              │    │
│  │  │   Entities   │  │  Use Cases   │              │    │
│  │  └──────────────┘  └──────────────┘              │    │
│  │                                                    │    │
│  │  ┌──────────────┐                                │    │
│  │  │ Repositories │  (Interfaces only)              │    │
│  │  │ (Interfaces) │                                │    │
│  │  └──────────────┘                                │    │
│  └────────────────────────────────────────────────────┘    │
│                           │                                │
│  ┌────────────────────────▼───────────────────────────┐    │
│  │                Data Layer                          │    │
│  │                                                    │    │
│  │  ┌──────────────┐  ┌──────────────┐              │    │
│  │  │ Repositories │  │ Data Sources │              │    │
│  │  │(Implementations)│ (Local/Remote)│              │    │
│  │  └──────────────┘  └──────────────┘              │    │
│  │                                                    │    │
│  │  ┌──────────────┐  ┌──────────────┐              │    │
│  │  │     DTOs     │  │   Mappers    │              │    │
│  │  └──────────────┘  └──────────────┘              │    │
│  └────────────────────────────────────────────────────┘    │
│                           │                                │
│  ┌────────────────────────▼───────────────────────────┐    │
│  │          Infrastructure/Services                   │    │
│  │                                                    │    │
│  │  ┌──────────────┐  ┌──────────────┐              │    │
│  │  │    SQLite    │  │   Supabase   │              │    │
│  │  │    Local     │  │    Remote    │              │    │
│  │  └──────────────┘  └──────────────┘              │    │
│  │                                                    │    │
│  │  ┌──────────────┐  ┌──────────────┐              │    │
│  │  │ Sync Service │  │  Auth Service│              │    │
│  │  └──────────────┘  └──────────────┘              │    │
│  └────────────────────────────────────────────────────┘    │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### Component Descriptions

#### 1. Presentation Layer (UI + State)

**Responsibilities:**
- Render UI widgets
- Handle user interactions
- Manage UI state via Riverpod providers
- Display loading/error/success states
- Navigate between screens

**Key Technologies:**
- `flutter` - UI framework
- `riverpod` - State management
- `go_router` - Navigation
- `flutter_hooks` - Widget lifecycle helpers

**Example Structure:**
```dart
// lib/features/sleep_log/presentation/screens/sleep_log_screen.dart
class SleepLogScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(sleepLogControllerProvider);
    
    return state.when(
      data: (data) => _buildForm(data),
      loading: () => LoadingIndicator(),
      error: (error, stack) => ErrorView(error),
    );
  }
}

// lib/features/sleep_log/presentation/controllers/sleep_log_controller.dart
@riverpod
class SleepLogController extends _$SleepLogController {
  @override
  Future<SleepLogState> build() async {
    return SleepLogState.initial();
  }
  
  Future<void> saveSleepLog(SleepLogInput input) async {
    state = const AsyncValue.loading();
    
    final useCase = ref.read(createSleepLogUseCaseProvider);
    final result = await useCase.execute(input);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (sleepLog) => AsyncValue.data(SleepLogState.success(sleepLog)),
    );
  }
}
```

#### 2. Domain Layer (Business Logic)

**Responsibilities:**
- Define core business entities
- Implement use cases (business rules)
- Define repository contracts (interfaces)
- Domain-specific validation
- Domain events

**Key Characteristics:**
- Pure Dart (NO Flutter dependencies)
- NO external packages (except maybe `dartz` for functional programming)
- Highly testable (unit tests only)

**Example Structure:**
```dart
// lib/core/domain/entities/sleep_log.dart
class SleepLog {
  final String id;
  final String userId;
  final DateTime bedTime;
  final DateTime wakeTime;
  final int qualityRating; // 1-5
  final String? notes;
  final DateTime createdAt;
  
  const SleepLog({
    required this.id,
    required this.userId,
    required this.bedTime,
    required this.wakeTime,
    required this.qualityRating,
    this.notes,
    required this.createdAt,
  });
  
  // Business logic - calculate sleep duration
  Duration get duration => wakeTime.difference(bedTime);
  
  // Business logic - calculate sleep debt
  double calculateDebt(double baselineHours) {
    final actualHours = duration.inMinutes / 60.0;
    return baselineHours - actualHours;
  }
  
  // Business validation
  bool isValid() {
    return wakeTime.isAfter(bedTime) &&
           qualityRating >= 1 &&
           qualityRating <= 5;
  }
}

// lib/core/domain/repositories/sleep_log_repository.dart
abstract class SleepLogRepository {
  Future<Either<Failure, SleepLog>> createSleepLog(SleepLog log);
  Future<Either<Failure, List<SleepLog>>> getSleepLogs(String userId, {int limit = 30});
  Future<Either<Failure, SleepLog>> getSleepLogById(String id);
  Future<Either<Failure, void>> deleteSleepLog(String id);
  Future<Either<Failure, void>> syncPendingLogs();
  Stream<List<SleepLog>> watchSleepLogs(String userId);
}

// lib/core/domain/usecases/create_sleep_log.dart
class CreateSleepLog {
  final SleepLogRepository repository;
  
  CreateSleepLog(this.repository);
  
  Future<Either<Failure, SleepLog>> execute(SleepLogInput input) async {
    // Business validation
    if (input.wakeTime.isBefore(input.bedTime)) {
      return Left(ValidationFailure('Wake time must be after bed time'));
    }
    
    // Create entity
    final sleepLog = SleepLog(
      id: Uuid().v4(),
      userId: input.userId,
      bedTime: input.bedTime,
      wakeTime: input.wakeTime,
      qualityRating: input.qualityRating,
      notes: input.notes,
      createdAt: DateTime.now(),
    );
    
    // Delegate to repository
    return repository.createSleepLog(sleepLog);
  }
}
```

#### 3. Data Layer (Implementation)

**Responsibilities:**
- Implement repository interfaces
- Handle data source coordination (local + remote)
- Map between DTOs and domain entities
- Handle sync logic
- Cache management

**Key Technologies:**
- `sqflite` - Local SQLite database
- `supabase_flutter` - Remote Supabase client
- `dio` - HTTP client (for custom endpoints if needed)

**Example Structure:**
```dart
// lib/core/data/repositories/sleep_log_repository_impl.dart
class SleepLogRepositoryImpl implements SleepLogRepository {
  final SleepLogLocalDataSource localDataSource;
  final SleepLogRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  
  SleepLogRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });
  
  @override
  Future<Either<Failure, SleepLog>> createSleepLog(SleepLog log) async {
    try {
      // Save locally first (offline-first)
      await localDataSource.insertSleepLog(log);
      
      // Try sync to remote if online
      if (await networkInfo.isConnected) {
        try {
          final remoteLog = await remoteDataSource.createSleepLog(log);
          // Update local with server response (server ID, timestamps)
          await localDataSource.updateSleepLog(remoteLog);
          return Right(remoteLog);
        } catch (e) {
          // Mark as pending sync and return local version
          await localDataSource.markPendingSync(log.id);
          return Right(log);
        }
      }
      
      // Offline - mark for sync later
      await localDataSource.markPendingSync(log.id);
      return Right(log);
      
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
  
  @override
  Stream<List<SleepLog>> watchSleepLogs(String userId) {
    return localDataSource.watchSleepLogs(userId).map((dtos) {
      return dtos.map((dto) => dto.toEntity()).toList();
    });
  }
}

// lib/core/data/datasources/sleep_log_local_datasource.dart
abstract class SleepLogLocalDataSource {
  Future<void> insertSleepLog(SleepLog log);
  Future<List<SleepLogDTO>> getSleepLogs(String userId, {int limit = 30});
  Stream<List<SleepLogDTO>> watchSleepLogs(String userId);
  Future<void> markPendingSync(String id);
  Future<List<SleepLogDTO>> getPendingSyncLogs();
}

class SleepLogLocalDataSourceImpl implements SleepLogLocalDataSource {
  final Database database;
  
  SleepLogLocalDataSourceImpl(this.database);
  
  @override
  Future<void> insertSleepLog(SleepLog log) async {
    await database.insert(
      'sleep_logs',
      SleepLogDTO.fromEntity(log).toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  
  @override
  Stream<List<SleepLogDTO>> watchSleepLogs(String userId) {
    // Use Flutter stream or polling approach
    // NOTE: SQLite doesn't natively support reactive queries
    // Options: 1) Polling, 2) Manual stream updates, 3) Use drift package
    return Stream.periodic(Duration(seconds: 1), (_) async {
      final maps = await database.query(
        'sleep_logs',
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'created_at DESC',
      );
      return maps.map((m) => SleepLogDTO.fromJson(m)).toList();
    }).asyncMap((future) => future);
  }
}

// lib/core/data/datasources/sleep_log_remote_datasource.dart
abstract class SleepLogRemoteDataSource {
  Future<SleepLog> createSleepLog(SleepLog log);
  Future<List<SleepLog>> getSleepLogs(String userId, {int limit = 30});
}

class SleepLogRemoteDataSourceImpl implements SleepLogRemoteDataSource {
  final SupabaseClient supabase;
  
  SleepLogRemoteDataSourceImpl(this.supabase);
  
  @override
  Future<SleepLog> createSleepLog(SleepLog log) async {
    final response = await supabase
        .from('sleep_logs')
        .insert(SleepLogDTO.fromEntity(log).toJson())
        .select()
        .single();
    
    return SleepLogDTO.fromJson(response).toEntity();
  }
}

// lib/core/data/models/sleep_log_dto.dart
class SleepLogDTO {
  final String id;
  final String user_id; // Snake case for database
  final String bed_time;
  final String wake_time;
  final int quality_rating;
  final String? notes;
  final String created_at;
  
  SleepLogDTO({
    required this.id,
    required this.user_id,
    required this.bed_time,
    required this.wake_time,
    required this.quality_rating,
    this.notes,
    required this.created_at,
  });
  
  // From domain entity
  factory SleepLogDTO.fromEntity(SleepLog entity) {
    return SleepLogDTO(
      id: entity.id,
      user_id: entity.userId,
      bed_time: entity.bedTime.toIso8601String(),
      wake_time: entity.wakeTime.toIso8601String(),
      quality_rating: entity.qualityRating,
      notes: entity.notes,
      created_at: entity.createdAt.toIso8601String(),
    );
  }
  
  // To domain entity
  SleepLog toEntity() {
    return SleepLog(
      id: id,
      userId: user_id,
      bedTime: DateTime.parse(bed_time),
      wakeTime: DateTime.parse(wake_time),
      qualityRating: quality_rating,
      notes: notes,
      createdAt: DateTime.parse(created_at),
    );
  }
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': user_id,
    'bed_time': bed_time,
    'wake_time': wake_time,
    'quality_rating': quality_rating,
    'notes': notes,
    'created_at': created_at,
  };
  
  factory SleepLogDTO.fromJson(Map<String, dynamic> json) {
    return SleepLogDTO(
      id: json['id'],
      user_id: json['user_id'],
      bed_time: json['bed_time'],
      wake_time: json['wake_time'],
      quality_rating: json['quality_rating'],
      notes: json['notes'],
      created_at: json['created_at'],
    );
  }
}
```

---

## State Management Strategy

### Riverpod 2.x Architecture

**Why Riverpod?**

✅ **Compile-time safety**: No runtime errors from missing providers  
✅ **Testability**: Easy to mock providers in tests  
✅ **Type-safe**: Full type inference, autocomplete  
✅ **Dependency injection**: Built-in DI without boilerplate  
✅ **Code generation**: @riverpod annotation for clean syntax  
✅ **Performance**: Fine-grained reactivity, minimal rebuilds  

### Provider Types & Usage

```dart
// 1. Simple Provider (immutable value)
@riverpod
String appVersion(AppVersionRef ref) => '1.0.0';

// 2. Future Provider (async data)
@riverpod
Future<User> currentUser(CurrentUserRef ref) async {
  final authService = ref.watch(authServiceProvider);
  return authService.getCurrentUser();
}

// 3. Stream Provider (reactive data)
@riverpod
Stream<List<SleepLog>> sleepLogs(SleepLogsRef ref, String userId) {
  final repository = ref.watch(sleepLogRepositoryProvider);
  return repository.watchSleepLogs(userId);
}

// 4. Notifier Provider (mutable state with methods)
@riverpod
class SleepLogController extends _$SleepLogController {
  @override
  FutureOr<SleepLogState> build() => SleepLogState.initial();
  
  Future<void> createLog(SleepLogInput input) async {
    state = const AsyncValue.loading();
    
    final useCase = ref.read(createSleepLogUseCaseProvider);
    final result = await useCase.execute(input);
    
    state = result.fold(
      (failure) => AsyncValue.error(failure, StackTrace.current),
      (log) => AsyncValue.data(SleepLogState.success(log)),
    );
  }
}

// 5. Family Provider (parameterized provider)
@riverpod
Future<SleepLog> sleepLogById(SleepLogByIdRef ref, String id) async {
  final repository = ref.watch(sleepLogRepositoryProvider);
  final result = await repository.getSleepLogById(id);
  return result.getOrElse(() => throw Exception('Log not found'));
}
```

### Dependency Injection Pattern

```dart
// lib/core/providers/datasources.dart
@riverpod
Database database(DatabaseRef ref) {
  throw UnimplementedError('Initialized in main()');
}

@riverpod
SupabaseClient supabase(SupabaseRef ref) {
  return Supabase.instance.client;
}

// lib/core/providers/repositories.dart
@riverpod
SleepLogRepository sleepLogRepository(SleepLogRepositoryRef ref) {
  return SleepLogRepositoryImpl(
    localDataSource: ref.watch(sleepLogLocalDataSourceProvider),
    remoteDataSource: ref.watch(sleepLogRemoteDataSourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  );
}

@riverpod
SleepLogLocalDataSource sleepLogLocalDataSource(
  SleepLogLocalDataSourceRef ref,
) {
  return SleepLogLocalDataSourceImpl(
    database: ref.watch(databaseProvider),
  );
}

@riverpod
SleepLogRemoteDataSource sleepLogRemoteDataSource(
  SleepLogRemoteDataSourceRef ref,
) {
  return SleepLogRemoteDataSourceImpl(
    supabase: ref.watch(supabaseProvider),
  );
}

// lib/core/providers/usecases.dart
@riverpod
CreateSleepLog createSleepLogUseCase(CreateSleepLogUseCaseRef ref) {
  return CreateSleepLog(
    repository: ref.watch(sleepLogRepositoryProvider),
  );
}

// main.dart - Override for testing/initialization
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize database
  final database = await openDatabase('sleep_tracker.db', version: 1);
  
  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(database),
      ],
      child: MyApp(),
    ),
  );
}
```

### State Management Best Practices

1. **Keep providers small and focused** - One responsibility per provider
2. **Use `.family` for parameterized providers** - Automatic caching by parameter
3. **Leverage `.autoDispose`** - Clean up when no longer watched
4. **Use `AsyncValue` for async states** - Handles loading/error/data automatically
5. **Never mutate state directly** - Always assign new state values
6. **Organize providers by feature** - Co-locate with related code

---

## Data Flow Architecture

### Request Flow (User Action → Backend → UI Update)

```
User Taps "Save Sleep Log"
           │
           ▼
    SleepLogScreen
    (Presentation)
           │
           ▼
  SleepLogController
  (Riverpod Notifier)
           │
           ▼
   CreateSleepLogUseCase
   (Domain Layer)
           │
           ▼
   SleepLogRepository
   (Domain Interface)
           │
           ▼
 SleepLogRepositoryImpl
   (Data Layer)
           │
           ├───────────────────────┐
           │                       │
           ▼                       ▼
  LocalDataSource         RemoteDataSource
  (SQLite Insert)         (Supabase Insert)
           │                       │
           │                       │
           ▼                       ▼
    Local DB Updated         Server Updated
           │                       │
           └───────────────────────┘
                     │
                     ▼
            Success/Failure Result
                     │
                     ▼
          Controller Updates State
                     │
                     ▼
            UI Rebuilds (Reactive)
```

### Sync Flow (Background Sync)

```
App Starts / Network Connected
           │
           ▼
    SyncService (Background)
           │
           ▼
  Check Pending Sync Queue
  (SQLite: is_synced = false)
           │
           ▼
    Get All Pending Logs
           │
           ▼
   For Each Pending Log:
           │
           ├─► Upload to Supabase
           │          │
           │          ▼
           │   Success? Update local
           │   is_synced = true
           │          │
           │          ▼
           │   Failure? Mark retry_count++
           │          │
           └──────────┘
                     │
                     ▼
         Emit Sync Status Event
                     │
                     ▼
           UI Shows Sync Status
```

### Real-time Update Flow (Supabase Realtime)

```
User Creates Log on Device A
           │
           ▼
    Saved to Supabase
           │
           ▼
  Supabase Realtime Channel
  broadcasts INSERT event
           │
           ▼
    Device B subscribed
    to sleep_logs channel
           │
           ▼
  RemoteDataSource receives
  real-time update
           │
           ▼
  Save to Local Database
           │
           ▼
  Stream emits new data
           │
           ▼
 UI auto-updates (reactive)
```

---

## Flutter Project Structure

### Feature-First Architecture

```
lib/
├── main.dart                          # App entry point
├── app.dart                           # MaterialApp configuration
│
├── core/                              # Shared across features
│   ├── domain/
│   │   ├── entities/
│   │   │   ├── sleep_log.dart
│   │   │   ├── user.dart
│   │   │   └── sleep_goal.dart
│   │   ├── repositories/              # Abstract interfaces
│   │   │   ├── sleep_log_repository.dart
│   │   │   ├── user_repository.dart
│   │   │   └── auth_repository.dart
│   │   ├── usecases/
│   │   │   ├── create_sleep_log.dart
│   │   │   ├── calculate_sleep_debt.dart
│   │   │   └── get_energy_prediction.dart
│   │   └── failures/
│   │       └── failures.dart          # Failure types
│   │
│   ├── data/
│   │   ├── models/                    # DTOs
│   │   │   ├── sleep_log_dto.dart
│   │   │   └── user_dto.dart
│   │   ├── repositories/              # Implementations
│   │   │   ├── sleep_log_repository_impl.dart
│   │   │   └── user_repository_impl.dart
│   │   └── datasources/
│   │       ├── local/
│   │       │   ├── database_helper.dart
│   │       │   └── sleep_log_local_datasource.dart
│   │       └── remote/
│   │           ├── supabase_client.dart
│   │           └── sleep_log_remote_datasource.dart
│   │
│   ├── providers/                     # Riverpod providers
│   │   ├── datasources.dart
│   │   ├── repositories.dart
│   │   ├── usecases.dart
│   │   └── services.dart
│   │
│   └── utils/
│       ├── date_helpers.dart
│       ├── validators.dart
│       └── constants.dart
│
├── features/                          # Feature modules
│   ├── auth/
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   ├── login_screen.dart
│   │   │   │   └── signup_screen.dart
│   │   │   ├── widgets/
│   │   │   │   └── auth_form.dart
│   │   │   └── controllers/
│   │   │       └── auth_controller.dart
│   │   └── providers/
│   │       └── auth_providers.dart
│   │
│   ├── dashboard/
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   └── dashboard_screen.dart
│   │   │   ├── widgets/
│   │   │   │   ├── sleep_debt_card.dart
│   │   │   │   ├── energy_chart.dart
│   │   │   │   └── last_night_summary.dart
│   │   │   └── controllers/
│   │   │       └── dashboard_controller.dart
│   │   └── providers/
│   │       └── dashboard_providers.dart
│   │
│   ├── sleep_log/
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   └── sleep_log_screen.dart
│   │   │   ├── widgets/
│   │   │   │   ├── time_picker_field.dart
│   │   │   │   └── quality_rating.dart
│   │   │   └── controllers/
│   │   │       └── sleep_log_controller.dart
│   │   └── providers/
│   │       └── sleep_log_providers.dart
│   │
│   ├── sleep_history/
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   └── history_screen.dart
│   │   │   ├── widgets/
│   │   │   │   ├── sleep_entry_tile.dart
│   │   │   │   └── weekly_stats_card.dart
│   │   │   └── controllers/
│   │   │       └── history_controller.dart
│   │   └── providers/
│   │       └── history_providers.dart
│   │
│   ├── insights/
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   └── insights_screen.dart
│   │   │   ├── widgets/
│   │   │   │   ├── trends_chart.dart
│   │   │   │   └── recommendation_card.dart
│   │   │   └── controllers/
│   │   │       └── insights_controller.dart
│   │   └── providers/
│   │       └── insights_providers.dart
│   │
│   ├── settings/
│   │   ├── presentation/
│   │   │   ├── screens/
│   │   │   │   └── settings_screen.dart
│   │   │   ├── widgets/
│   │   │   │   └── settings_tile.dart
│   │   │   └── controllers/
│   │   │       └── settings_controller.dart
│   │   └── providers/
│   │       └── settings_providers.dart
│   │
│   └── onboarding/
│       ├── presentation/
│       │   ├── screens/
│       │   │   ├── welcome_screen.dart
│       │   │   ├── goal_setup_screen.dart
│       │   │   └── permissions_screen.dart
│       │   └── widgets/
│       │       └── onboarding_page.dart
│       └── providers/
│           └── onboarding_providers.dart
│
├── services/                          # Cross-cutting services
│   ├── sync_service.dart
│   ├── notification_service.dart
│   ├── analytics_service.dart
│   └── storage_service.dart
│
├── theme/                             # From UI_UX_DESIGN.md
│   ├── app_colors.dart
│   ├── color_schemes.dart
│   ├── text_theme.dart
│   └── app_theme.dart
│
├── components/                        # Shared widgets
│   ├── buttons/
│   │   ├── primary_button.dart
│   │   └── secondary_button.dart
│   ├── cards/
│   │   └── base_card.dart
│   └── inputs/
│       └── text_input.dart
│
└── routing/
    ├── app_router.dart                # go_router configuration
    └── routes.dart                    # Route names
```

### File Size Guidelines

- **Screens**: 150-300 lines (delegate to widgets if larger)
- **Widgets**: 50-150 lines (single responsibility)
- **Controllers**: 100-200 lines (split if managing multiple concerns)
- **Repositories**: 150-300 lines (split by feature if larger)
- **Use Cases**: 30-100 lines (one use case per file)

---

## Supabase Backend Architecture

### Services Used

1. **PostgreSQL Database** - Primary data store
2. **Authentication** - Built-in auth with email/OAuth
3. **Storage** - Audio files, user backups
4. **Edge Functions** - Custom server logic (sleep debt calculations)
5. **Realtime** - Live database subscriptions
6. **Row-Level Security (RLS)** - Data isolation per user

### Database Schema Design

See **API_DESIGN.md** for detailed schema definitions.

### Edge Functions Architecture

```typescript
// supabase/functions/calculate-sleep-debt/index.ts
import { serve } from 'https://deno.land/std@0.168.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

serve(async (req) => {
  const { userId, days } = await req.json()
  
  // Create authenticated Supabase client
  const supabaseClient = createClient(
    Deno.env.get('SUPABASE_URL') ?? '',
    Deno.env.get('SUPABASE_ANON_KEY') ?? '',
    { global: { headers: { Authorization: req.headers.get('Authorization')! } } }
  )
  
  // Fetch sleep logs from last N days
  const { data: logs, error } = await supabaseClient
    .from('sleep_logs')
    .select('bed_time, wake_time')
    .eq('user_id', userId)
    .gte('created_at', new Date(Date.now() - days * 24 * 60 * 60 * 1000).toISOString())
    .order('created_at', { ascending: false })
  
  if (error) throw error
  
  // Calculate sleep debt
  const baseline = 8.0 // TODO: Get from user profile
  let totalDebt = 0
  
  for (const log of logs) {
    const duration = (new Date(log.wake_time).getTime() - new Date(log.bed_time).getTime()) / (1000 * 60 * 60)
    totalDebt += Math.max(0, baseline - duration)
  }
  
  return new Response(
    JSON.stringify({
      debt_hours: totalDebt,
      baseline_hours: baseline,
      nights_analyzed: logs.length,
    }),
    { headers: { 'Content-Type': 'application/json' } },
  )
})
```

### Real-time Subscriptions

```dart
// lib/core/data/datasources/sleep_log_remote_datasource.dart
class SleepLogRemoteDataSourceImpl implements SleepLogRemoteDataSource {
  final SupabaseClient supabase;
  StreamController<List<SleepLog>>? _controller;
  
  Stream<List<SleepLog>> watchSleepLogs(String userId) {
    _controller = StreamController<List<SleepLog>>();
    
    // Subscribe to real-time changes
    final subscription = supabase
      .from('sleep_logs:user_id=eq.$userId')
      .stream(primaryKey: ['id'])
      .listen((data) {
        final logs = data.map((json) => SleepLogDTO.fromJson(json).toEntity()).toList();
        _controller!.add(logs);
      });
    
    return _controller!.stream;
  }
}
```

---

## Offline-First Architecture

### Strategy: Local-First with Background Sync

```
┌──────────────────────────────────────────────────┐
│          Always Write to Local First             │
│                                                  │
│  User Action ──► SQLite ──► Success Response    │
│                     │                            │
│                     └──► Queue for Sync          │
└──────────────────────────────────────────────────┘
                          │
                          ▼
┌──────────────────────────────────────────────────┐
│            Background Sync Service               │
│                                                  │
│  Network Available? ──Yes──► Upload to Supabase │
│         │                           │            │
│         No                    Success? ──Yes──►  │
│         │                           │    Mark Synced
│    Retry Later               Failure? ──No──►   │
│                                      │           │
│                               Retry with Backoff │
└──────────────────────────────────────────────────┘
```

### Conflict Resolution Strategy

**Last-Write-Wins (LWW)** with client-side timestamps:

1. Each record has `created_at` and `updated_at` (server timestamps)
2. Each record has `local_updated_at` (client timestamp)
3. On sync conflict, compare `local_updated_at` vs `updated_at`
4. Most recent timestamp wins
5. User notification for major conflicts (optional)

### Sync Queue Implementation

```dart
// lib/services/sync_service.dart
class SyncService {
  final SleepLogRepository repository;
  final NetworkInfo networkInfo;
  
  Timer? _syncTimer;
  
  SyncService({
    required this.repository,
    required this.networkInfo,
  });
  
  // Start periodic background sync (every 5 minutes)
  void startPeriodicSync() {
    _syncTimer = Timer.periodic(Duration(minutes: 5), (_) {
      syncPendingChanges();
    });
  }
  
  Future<void> syncPendingChanges() async {
    if (!await networkInfo.isConnected) {
      print('Offline - skipping sync');
      return;
    }
    
    final result = await repository.syncPendingLogs();
    
    result.fold(
      (failure) => print('Sync failed: ${failure.message}'),
      (_) => print('Sync completed successfully'),
    );
  }
  
  void stopPeriodicSync() {
    _syncTimer?.cancel();
  }
}

// Initialize in main.dart
void main() {
  final syncService = SyncService(
    repository: sleepLogRepository,
    networkInfo: networkInfo,
  );
  
  syncService.startPeriodicSync();
  
  runApp(MyApp());
}
```

---

## Security Architecture

### Authentication Flow

```
1. User opens app
       │
       ▼
2. Check stored token (SecureStorage)
       │
       ├─► Valid? ──Yes──► Auto-login
       │                      │
       └─► No/Expired ─────────┤
                              │
                              ▼
3. Show Login Screen
       │
       ▼
4. User enters credentials
       │
       ▼
5. Call Supabase Auth API
       │
       ├─► Success ──► Store tokens (SecureStorage)
       │                        │
       └─► Failure ──► Show error
                              │
                              ▼
6. Navigate to Dashboard
```

### Security Best Practices

#### 1. Secure Token Storage

```dart
// lib/core/data/datasources/auth_local_datasource.dart
class AuthLocalDataSource {
  final FlutterSecureStorage storage;
  
  Future<void> saveTokens(String accessToken, String refreshToken) async {
    await storage.write(key: 'access_token', value: accessToken);
    await storage.write(key: 'refresh_token', value: refreshToken);
  }
  
  Future<String?> getAccessToken() async {
    return await storage.read(key: 'access_token');
  }
}
```

#### 2. Row-Level Security (RLS) Policies

See **API_DESIGN.md** for detailed RLS policies.

#### 3. API Key Protection

```dart
// Never commit API keys to git
// Use environment variables or secure config

// lib/core/config/env_config.dart
class EnvConfig {
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '', // Will fail if not provided
  );
  
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );
}

// Run with: flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

#### 4. Input Validation

```dart
// lib/core/utils/validators.dart
class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Email required';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(value) ? null : 'Invalid email';
  }
  
  static String? sleepTime(DateTime? bedTime, DateTime? wakeTime) {
    if (bedTime == null || wakeTime == null) return 'Times required';
    if (wakeTime.isBefore(bedTime)) return 'Wake time must be after bed time';
    final duration = wakeTime.difference(bedTime);
    if (duration.inHours > 24) return 'Sleep duration cannot exceed 24 hours';
    return null;
  }
}
```

---

## Performance Architecture

### Optimization Strategies

#### 1. Lazy Loading with Pagination

```dart
// lib/features/sleep_history/presentation/controllers/history_controller.dart
@riverpod
class HistoryController extends _$HistoryController {
  static const int pageSize = 20;
  int currentPage = 0;
  bool hasMore = true;
  
  @override
  Future<List<SleepLog>> build() async {
    return loadInitialLogs();
  }
  
  Future<List<SleepLog>> loadInitialLogs() async {
    currentPage = 0;
    final repository = ref.read(sleepLogRepositoryProvider);
    final result = await repository.getSleepLogs(
      userId: 'current_user_id',
      limit: pageSize,
      offset: 0,
    );
    
    return result.fold(
      (_) => [],
      (logs) {
        hasMore = logs.length == pageSize;
        return logs;
      },
    );
  }
  
  Future<void> loadMore() async {
    if (!hasMore) return;
    
    final currentLogs = state.value ?? [];
    currentPage++;
    
    final repository = ref.read(sleepLogRepositoryProvider);
    final result = await repository.getSleepLogs(
      userId: 'current_user_id',
      limit: pageSize,
      offset: currentPage * pageSize,
    );
    
    result.fold(
      (_) {},
      (newLogs) {
        hasMore = newLogs.length == pageSize;
        state = AsyncValue.data([...currentLogs, ...newLogs]);
      },
    );
  }
}
```

#### 2. Image/Asset Caching

```dart
// Use cached_network_image for remote images
// Use flutter_svg for vector assets

// pubspec.yaml
dependencies:
  cached_network_image: ^3.3.0
  flutter_svg: ^2.0.9

// Usage
CachedNetworkImage(
  imageUrl: 'https://example.com/avatar.jpg',
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
  cacheKey: userId, // Custom cache key
  memCacheHeight: 200, // Resize in memory
)
```

#### 3. Chart Performance

```dart
// lib/components/charts/sleep_chart.dart
class SleepChart extends StatelessWidget {
  final List<SleepLog> logs;
  
  // Limit data points for performance
  static const int maxDataPoints = 30;
  
  @override
  Widget build(BuildContext context) {
    // Downsample if too many points
    final displayLogs = logs.length > maxDataPoints
        ? logs.sublist(0, maxDataPoints)
        : logs;
    
    return LineChart(
      LineChartData(
        // Use spot count limit
        lineBarsData: [
          LineChartBarData(
            spots: _generateSpots(displayLogs),
            isCurved: true,
            dotData: FlDotData(show: false), // Hide dots for performance
          ),
        ],
      ),
    );
  }
}
```

#### 4. Build Optimization

```dart
// Use const constructors wherever possible
const PrimaryButton(
  text: 'Save',
  onPressed: _handleSave,
);

// Use keys for list items
ListView.builder(
  itemCount: logs.length,
  itemBuilder: (context, index) {
    return SleepEntryTile(
      key: ValueKey(logs[index].id), // Preserve state on rebuild
      log: logs[index],
    );
  },
);

// Separate complex widgets
// Instead of:
Widget build(BuildContext context) {
  return Column(
    children: [
      ComplexWidget1(), // Rebuilt every time
      ComplexWidget2(),
    ],
  );
}

// Do:
Widget build(BuildContext context) {
  return Column(
    children: [
      _buildComplexWidget1(), // Can extract to const if possible
      _buildComplexWidget2(),
    ],
  );
}
```

---

## Testing Architecture

### Test Pyramid

```
        ┌───────────┐
        │    E2E    │  5% - Integration tests
        │  Tests    │     (Full app flows)
        └───────────┘
      ┌───────────────┐
      │  Integration  │  15% - Widget + Repository
      │     Tests     │      (Screen + Data)
      └───────────────┘
    ┌───────────────────┐
    │   Widget Tests    │  30% - UI Component tests
    │                   │      (Widgets in isolation)
    └───────────────────┘
  ┌───────────────────────┐
  │     Unit Tests         │  50% - Business logic
  │                       │      (Use cases, Entities)
  └───────────────────────┘
```

### Test Coverage Targets

- **Overall**: 80%+
- **Domain Layer (Use Cases)**: 90%+ (business logic is critical)
- **Data Layer (Repositories)**: 70%+
- **Presentation Layer (Controllers)**: 60%+

### Testing Examples

```dart
// test/core/domain/usecases/create_sleep_log_test.dart
void main() {
  late CreateSleepLog useCase;
  late MockSleepLogRepository mockRepository;
  
  setUp(() {
    mockRepository = MockSleepLogRepository();
    useCase = CreateSleepLog(mockRepository);
  });
  
  group('CreateSleepLog', () {
    test('should return SleepLog when repository succeeds', () async {
      // Arrange
      final input = SleepLogInput(
        userId: 'user123',
        bedTime: DateTime(2026, 2, 27, 22, 0),
        wakeTime: DateTime(2026, 2, 28, 6, 30),
        qualityRating: 4,
      );
      
      final expectedLog = SleepLog(
        id: 'log123',
        userId: input.userId,
        bedTime: input.bedTime,
        wakeTime: input.wakeTime,
        qualityRating: input.qualityRating,
        createdAt: DateTime.now(),
      );
      
      when(mockRepository.createSleepLog(any))
          .thenAnswer((_) async => Right(expectedLog));
      
      // Act
      final result = await useCase.execute(input);
      
      // Assert
      expect(result, Right(expectedLog));
      verify(mockRepository.createSleepLog(any)).called(1);
    });
    
    test('should return ValidationFailure when wake time is before bed time', () async {
      // Arrange
      final input = SleepLogInput(
        userId: 'user123',
        bedTime: DateTime(2026, 2, 28, 6, 30),
        wakeTime: DateTime(2026, 2, 27, 22, 0), // Invalid!
        qualityRating: 4,
      );
      
      // Act
      final result = await useCase.execute(input);
      
      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, isA<ValidationFailure>()),
        (_) => fail('Should return failure'),
      );
      verifyNever(mockRepository.createSleepLog(any));
    });
  });
}

// test/features/sleep_log/presentation/controllers/sleep_log_controller_test.dart
void main() {
  late ProviderContainer container;
  late MockCreateSleepLog mockUseCase;
  
  setUp(() {
    mockUseCase = MockCreateSleepLog();
    
    container = ProviderContainer(
      overrides: [
        createSleepLogUseCaseProvider.overrideWithValue(mockUseCase),
      ],
    );
  });
  
  tearDown(() {
    container.dispose();
  });
  
  group('SleepLogController', () {
    test('should emit loading then success when use case succeeds', () async {
      // Arrange
      final input = SleepLogInput(/* ... */);
      final expectedLog = SleepLog(/* ... */);
      
      when(mockUseCase.execute(any))
          .thenAnswer((_) async => Right(expectedLog));
      
      final controller = container.read(sleepLogControllerProvider.notifier);
      
      // Act & Assert
      expect(
        container.read(sleepLogControllerProvider),
        const AsyncValue<SleepLogState>.loading(),
      );
      
      await controller.createLog(input);
      
      expect(
        container.read(sleepLogControllerProvider),
        AsyncValue.data(SleepLogState.success(expectedLog)),
      );
    });
  });
}
```

---

## Deployment Architecture

### Release Pipeline

```
Developer
    │
    ▼
Git Commit (feature branch)
    │
    ▼
GitHub Actions CI
    │
    ├─► Run Unit Tests
    ├─► Run Widget Tests
    ├─► Run Integration Tests
    ├─► Static Analysis (dart analyze)
    ├─► Code Coverage Check (>80%)
    │
    ▼
Pull Request Review
    │
    ▼
Merge to main
    │
    ▼
Build Release APK/IPA
    │
    ├─► Android: flutter build apk --release
    ├─► iOS: flutter build ipa --release
    │
    ▼
Upload to Stores
    │
    ├─► Google Play Console (Internal Testing → Beta → Production)
    ├─► Apple TestFlight → App Store
    │
    ▼
Monitor (Firebase Crashlytics, Analytics)
```

### Environment Configuration

```dart
// lib/core/config/environment.dart
enum Environment { dev, staging, production }

class EnvironmentConfig {
  static Environment get current {
    const env = String.fromEnvironment('ENV', defaultValue: 'dev');
    switch (env) {
      case 'staging':
        return Environment.staging;
      case 'production':
        return Environment.production;
      default:
        return Environment.dev;
    }
  }
  
  static String get supabaseUrl {
    switch (current) {
      case Environment.dev:
        return 'https://dev.supabase.co';
      case Environment.staging:
        return 'https://staging.supabase.co';
      case Environment.production:
        return 'https://prod.supabase.co';
    }
  }
}

// Run with: flutter run --dart-define=ENV=production
```

### CI/CD GitHub Actions Example

```yaml
# .github/workflows/ci.yml
name: Flutter CI

on:
  pull_request:
    branches: [ main, develop ]
  push:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.16.0'
      
      - name: Install dependencies
        run: flutter pub get
      
      - name: Run code generation
        run: flutter pub run build_runner build --delete-conflicting-outputs
      
      - name: Analyze code
        run: flutter analyze
      
      - name: Run unit tests
        run: flutter test --coverage
      
      - name: Upload coverage
        uses: codecov/codecov-action@v3
        with:
          file: ./coverage/lcov.info
  
  build:
    needs: test
    runs-on: macos-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.16.0'
      
      - name: Build iOS
        run: flutter build ios --release --no-codesign
      
      - name: Build Android
        run: flutter build apk --release
```

---

## Next Steps

### Phase 1: Setup (Week 1)

1. **Initialize Flutter project**
   ```bash
   flutter create sleep_tracker
   cd sleep_tracker
   ```

2. **Add dependencies to `pubspec.yaml`**
   ```yaml
   dependencies:
     flutter:
       sdk: flutter
     
     # State Management
     flutter_riverpod: ^2.4.9
     riverpod_annotation: ^2.3.3
     
     # Database
     sqflite: ^2.3.0
     path: ^1.8.3
     
     # Backend
     supabase_flutter: ^2.0.0
     
     # Network
     dio: ^5.4.0
     connectivity_plus: ^5.0.2
     
     # UI
     google_fonts: ^6.1.0
     fl_chart: ^0.66.0
     
     # Navigation
     go_router: ^13.0.0
     
     # Storage
     flutter_secure_storage: ^9.0.0
     shared_preferences: ^2.2.2
     
     # Utils
     intl: ^0.18.1
     uuid: ^4.2.1
     dartz: ^0.10.1
   
   dev_dependencies:
     flutter_test:
       sdk: flutter
     flutter_lints: ^3.0.1
     
     # Code Generation
     build_runner: ^2.4.7
     riverpod_generator: ^2.3.9
     
     # Testing
     mockito: ^5.4.4
   ```

3. **Setup Supabase project** (see API_DESIGN.md)

4. **Create folder structure** (as defined in this document)

### Phase 2: Core Implementation (Week 2)

1. Implement domain entities
2. Create repository interfaces
3. Implement use cases
4. Setup Riverpod providers
5. Create local database schema

### Phase 3: UI Development (Weeks 3-8)

Follow ROADMAP.md Phase 1-6 timeline.

---

## Changelog

### Version 1.0 - February 27, 2026
- Initial technical architecture document
- Clean Architecture pattern with Feature-First structure
- Riverpod 2.x state management strategy
- Offline-first architecture with background sync
- Supabase backend integration
- Complete testing and deployment architecture
- Full project structure and code examples

---

## References

- [Clean Architecture (Robert C. Martin)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Architecture Blueprints](https://github.com/flutter/samples/tree/main/architecture)
- [Riverpod Documentation](https://riverpod.dev/)
- [Supabase Flutter Documentation](https://supabase.com/docs/guides/getting-started/flutter)
- [ROADMAP.md](./ROADMAP.md) - 6-month development timeline
- [UI_UX_DESIGN.md](./UI_UX_DESIGN.md) - Design system and components
- [API_DESIGN.md](./API_DESIGN.md) - Database schema and API endpoints
