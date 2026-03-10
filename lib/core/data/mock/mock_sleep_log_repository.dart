import 'package:dartz/dartz.dart';
import 'package:sleep_tracker/core/domain/entities/sleep_log.dart';
import 'package:sleep_tracker/core/domain/repositories/sleep_log_repository.dart';
import 'package:sleep_tracker/core/domain/failures/failures.dart';
import 'package:sleep_tracker/core/data/mock/mock_data.dart';

/// Mock sleep log repository for development without backend
class MockSleepLogRepository implements SleepLogRepository {
  final List<SleepLog> _sleepLogs = MockData.generateMockSleepLogs();

  @override
  Future<Either<Failure, SleepLog>> createSleepLog(SleepLog sleepLog) async {
    await Future.delayed(const Duration(milliseconds: 300));

    // Generate new ID
    final newLog = sleepLog.copyWith(
      id: 'mock-log-${DateTime.now().millisecondsSinceEpoch}',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    _sleepLogs.insert(0, newLog); // Add to beginning (most recent first)
    return Right(newLog);
  }

  @override
  Future<Either<Failure, void>> deleteSleepLog(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));

    _sleepLogs.removeWhere((log) => log.id == id);
    return const Right(null);
  }

  @override
  Future<Either<Failure, List<SleepLog>>> getRecentSleepLogs({
    required String userId,
    int days = 7,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final cutoffDate = DateTime.now().subtract(Duration(days: days));
    final recentLogs = _sleepLogs
        .where((log) => log.userId == userId && log.createdAt.isAfter(cutoffDate))
        .toList();

    return Right(recentLogs);
  }

  @override
  Future<Either<Failure, SleepLog>> getSleepLog(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));

    try {
      final log = _sleepLogs.firstWhere((log) => log.id == id);
      return Right(log);
    } catch (e) {
      return const Left(DatabaseFailure('Sleep log not found'));
    }
  }

  @override
  Future<Either<Failure, List<SleepLog>>> getSleepLogs({
    required String userId,
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    var logs = _sleepLogs.where((log) => log.userId == userId);
    
    if (startDate != null) {
      logs = logs.where((log) => log.bedTime.isAfter(startDate));
    }
    
    if (endDate != null) {
      logs = logs.where((log) => log.bedTime.isBefore(endDate));
    }
    
    var logsList = logs.toList();
    
    if (limit != null && limit > 0) {
      logsList = logsList.take(limit).toList();
    }

    return Right(logsList);
  }
  
  @override
  Future<Either<Failure, List<SleepLog>>> getUnsyncedSleepLogs(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final unsyncedLogs = _sleepLogs
        .where((log) => log.userId == userId && log.needsSync)
        .toList();
    
    return Right(unsyncedLogs);
  }
  
  @override
  Future<Either<Failure, void>> markAsSynced(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    final index = _sleepLogs.indexWhere((log) => log.id == id);
    if (index == -1) {
      return const Left(DatabaseFailure('Sleep log not found'));
    }
    
    _sleepLogs[index] = _sleepLogs[index].copyWith(
      isSynced: true,
      needsSync: false,
    );
    
    return const Right(null);
  }

  @override
  Future<Either<Failure, int>> syncSleepLogs(String userId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Mock: mark all unsynced logs for this user as synced
    final unsyncedLogs = _sleepLogs
        .where((log) => log.userId == userId && log.needsSync)
        .toList();
    
    for (final log in unsyncedLogs) {
      final index = _sleepLogs.indexWhere((l) => l.id == log.id);
      if (index != -1) {
        _sleepLogs[index] = log.copyWith(isSynced: true, needsSync: false);
      }
    }
    
    return Right(unsyncedLogs.length);
  }

  @override
  Future<Either<Failure, SleepLog>> updateSleepLog(SleepLog sleepLog) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final index = _sleepLogs.indexWhere((log) => log.id == sleepLog.id);
    if (index == -1) {
      return const Left(DatabaseFailure('Sleep log not found'));
    }

    final updatedLog = sleepLog.copyWith(updatedAt: DateTime.now());
    _sleepLogs[index] = updatedLog;

    return Right(updatedLog);
  }

  // Helper method to reset mock data
  void resetMockData() {
    _sleepLogs.clear();
    _sleepLogs.addAll(MockData.generateMockSleepLogs());
  }

  // Helper method to get all logs (for debugging)
  List<SleepLog> getAllLogs() {
    return List.unmodifiable(_sleepLogs);
  }
}
