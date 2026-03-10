import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/sleep_log.dart';
import '../repositories/sleep_log_repository.dart';

/// Use case for creating a new sleep log entry
/// Follows Single Responsibility Principle
class CreateSleepLog {
  final SleepLogRepository repository;

  CreateSleepLog(this.repository);

  /// Execute the use case
  /// Returns Either<Failure, SleepLog>
  Future<Either<Failure, SleepLog>> call(SleepLog sleepLog) async {
    // Validate sleep log data
    if (sleepLog.bedTime.isAfter(sleepLog.wakeTime)) {
      return const Left(ValidationFailure('Wake time must be after bed time'));
    }

    if (sleepLog.qualityRating < 1 || sleepLog.qualityRating > 5) {
      return const Left(ValidationFailure('Quality rating must be between 1 and 5'));
    }

    // Delegate to repository
    return await repository.createSleepLog(sleepLog);
  }
}
