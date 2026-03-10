import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/sleep_log.dart';
import '../repositories/sleep_log_repository.dart';

/// Use case for getting recent sleep logs
class GetRecentSleepLogs {
  final SleepLogRepository repository;

  GetRecentSleepLogs(this.repository);

  /// Execute the use case
  /// [userId] - User ID to get logs for
  /// [days] - Number of recent days (default 7)
  /// Returns Either<Failure, List<SleepLog>>
  Future<Either<Failure, List<SleepLog>>> call({
    required String userId,
    int days = 7,
  }) async {
    if (userId.isEmpty) {
      return const Left(ValidationFailure('User ID cannot be empty'));
    }

    if (days <= 0) {
      return const Left(ValidationFailure('Days must be greater than 0'));
    }

    return await repository.getRecentSleepLogs(
      userId: userId,
      days: days,
    );
  }
}
