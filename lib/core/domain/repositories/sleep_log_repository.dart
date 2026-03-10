import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/sleep_log.dart';

/// Sleep log repository interface
abstract class SleepLogRepository {
  /// Create a new sleep log entry
  /// Returns Either<Failure, SleepLog>
  Future<Either<Failure, SleepLog>> createSleepLog(SleepLog sleepLog);

  /// Get sleep log by ID
  /// Returns Either<Failure, SleepLog>
  Future<Either<Failure, SleepLog>> getSleepLog(String id);

  /// Get all sleep logs for a user
  /// Returns Either<Failure, List<SleepLog>>
  Future<Either<Failure, List<SleepLog>>> getSleepLogs({
    required String userId,
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Get recent sleep logs (last 7 days by default)
  /// Returns Either<Failure, List<SleepLog>>
  Future<Either<Failure, List<SleepLog>>> getRecentSleepLogs({
    required String userId,
    int days = 7,
  });

  /// Update existing sleep log
  /// Returns Either<Failure, SleepLog>
  Future<Either<Failure, SleepLog>> updateSleepLog(SleepLog sleepLog);

  /// Delete sleep log
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> deleteSleepLog(String id);

  /// Get sleep logs that need to be synced to server
  /// Returns Either<Failure, List<SleepLog>>
  Future<Either<Failure, List<SleepLog>>> getUnsyncedSleepLogs(String userId);

  /// Mark sleep log as synced
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> markAsSynced(String id);

  /// Sync all unsynced sleep logs to server
  /// Returns Either<Failure, int> - number of logs synced
  Future<Either<Failure, int>> syncSleepLogs(String userId);
}
