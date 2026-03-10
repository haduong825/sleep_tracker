import 'package:dartz/dartz.dart';
import '../../domain/entities/sleep_log.dart';
import '../../domain/failures/failures.dart';
import '../../domain/repositories/sleep_log_repository.dart';
import '../datasources/local/sleep_log_local_datasource.dart';
import '../datasources/remote/sleep_log_remote_datasource.dart';
import '../models/sleep_log_dto.dart';

/// Implementation of SleepLogRepository with offline-first approach
class SleepLogRepositoryImpl implements SleepLogRepository {
  final SleepLogLocalDataSource localDataSource;
  final SleepLogRemoteDataSource remoteDataSource;

  SleepLogRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, SleepLog>> createSleepLog(SleepLog sleepLog) async {
    try {
      final dto = SleepLogDTO.fromDomain(sleepLog);
      
      // Save to local immediately (offline-first)
      await localDataSource.createSleepLog(dto.copyWith(isSynced: false));
      
      try {
        // Try to sync with remote
        await remoteDataSource.createSleepLog(dto);
        
        // Mark as synced in local
        await localDataSource.markAsSynced(dto.id);
        
        return Right(dto.copyWith(isSynced: true).toDomain());
      } catch (e) {
        // If remote fails, return local version (will sync later)
        return Right(dto.copyWith(isSynced: false).toDomain());
      }
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SleepLog>> getSleepLog(String id) async {
    try {
      // Try local first
      final localLog = await localDataSource.getSleepLog(id);
      
      if (localLog != null) {
        return Right(localLog.toDomain());
      }

      // Fetch from remote if not in local
      final remoteLog = await remoteDataSource.getSleepLog(id);
      
      if (remoteLog == null) {
        return const Left(NotFoundFailure('Sleep log not found'));
      }

      // Save to local
      await localDataSource.createSleepLog(remoteLog.copyWith(isSynced: true));
      
      return Right(remoteLog.toDomain());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SleepLog>>> getSleepLogs({
    required String userId,
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      // Get from local first (offline-first)
      final localLogs = await localDataSource.getSleepLogs(
        userId: userId,
        limit: limit,
        startDate: startDate,
        endDate: endDate,
      );
      
      // Sync with remote in background
      _syncSleepLogsInBackground(userId);
      
      return Right(localLogs.map((dto) => dto.toDomain()).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SleepLog>>> getRecentSleepLogs({
    required String userId,
    int days = 7,
  }) async {
    try {
      // Get from local first
      final localLogs = await localDataSource.getRecentSleepLogs(
        userId: userId,
        days: days,
      );
      
      // Sync with remote in background
      _syncRecentLogsInBackground(userId, days);
      
      return Right(localLogs.map((dto) => dto.toDomain()).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SleepLog>> updateSleepLog(SleepLog sleepLog) async {
    try {
      final dto = SleepLogDTO.fromDomain(sleepLog);
      
      // Update local immediately with unsynced flag
      await localDataSource.updateSleepLog(dto.copyWith(isSynced: false));
      
      try {
        // Try to sync with remote
        await remoteDataSource.updateSleepLog(dto);
        
        // Mark as synced
        await localDataSource.markAsSynced(dto.id);
      } catch (e) {
        // If remote fails, local is already updated (will sync later)
      }
      
      return Right(sleepLog);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteSleepLog(String id) async {
    try {
      // Delete from local immediately
      await localDataSource.deleteSleepLog(id);
      
      try {
        // Try to delete from remote
        await remoteDataSource.deleteSleepLog(id);
      } catch (e) {
        // Silent fail for remote deletion
        // TODO: Implement soft delete with sync queue
      }
      
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SleepLog>>> getUnsyncedSleepLogs(
    String userId,
  ) async {
    try {
      final unsyncedLogs = await localDataSource.getUnsyncedSleepLogs(userId);
      return Right(unsyncedLogs.map((dto) => dto.toDomain()).toList());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markAsSynced(String id) async {
    try {
      await localDataSource.markAsSynced(id);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> syncSleepLogs(String userId) async {
    try {
      // Get all unsynced logs from local
      final unsyncedLogs = await localDataSource.getUnsyncedSleepLogs(userId);
      
      if (unsyncedLogs.isEmpty) {
        return const Right(0);
      }

      try {
        // Batch sync to remote
        await remoteDataSource.syncSleepLogs(unsyncedLogs);
        
        // Mark all as synced
        for (final log in unsyncedLogs) {
          await localDataSource.markAsSynced(log.id);
        }
        
        return Right(unsyncedLogs.length);
      } catch (e) {
        return Left(NetworkFailure('Failed to sync sleep logs: ${e.toString()}'));
      }
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  /// Background sync for sleep logs
  Future<void> _syncSleepLogsInBackground(String userId) async {
    try {
      // Sync unsynced local logs to remote
      final unsyncedLogs = await localDataSource.getUnsyncedSleepLogs(userId);
      if (unsyncedLogs.isNotEmpty) {
        await remoteDataSource.syncSleepLogs(unsyncedLogs);
        for (final log in unsyncedLogs) {
          await localDataSource.markAsSynced(log.id);
        }
      }

      // Fetch latest from remote and update local
      final remoteLogs = await remoteDataSource.getSleepLogs(
        userId: userId,
        limit: 100,
      );
      
      for (final remoteLog in remoteLogs) {
        final localLog = await localDataSource.getSleepLog(remoteLog.id);
        if (localLog == null) {
          // New log from remote
          await localDataSource.createSleepLog(
            remoteLog.copyWith(isSynced: true),
          );
        }
      }
    } catch (_) {
      // Silent fail for background sync
    }
  }

  /// Background sync for recent logs
  Future<void> _syncRecentLogsInBackground(String userId, int days) async {
    try {
      final remoteLogs = await remoteDataSource.getRecentSleepLogs(
        userId: userId,
        days: days,
      );
      
      for (final remoteLog in remoteLogs) {
        final localLog = await localDataSource.getSleepLog(remoteLog.id);
        if (localLog == null) {
          await localDataSource.createSleepLog(
            remoteLog.copyWith(isSynced: true),
          );
        }
      }
    } catch (_) {
      // Silent fail for background sync
    }
  }
}
