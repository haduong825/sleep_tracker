import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/sleep_log.dart';
import '../entities/sleep_goal.dart';
import '../repositories/sleep_log_repository.dart';
import '../repositories/user_repository.dart';

/// Result of sleep debt calculation
class SleepDebtResult {
  final double totalDebtHours;
  final double averageSleepHours;
  final int daysAnalyzed;
  final List<SleepLog> sleepLogs;
  final SleepGoal sleepGoal;

  SleepDebtResult({
    required this.totalDebtHours,
    required this.averageSleepHours,
    required this.daysAnalyzed,
    required this.sleepLogs,
    required this.sleepGoal,
  });

  /// Is the user getting enough sleep on average?
  bool get isWellRested => totalDebtHours <= 0;

  /// Recommendation based on sleep debt
  String get recommendation {
    if (totalDebtHours <= 0) {
      return 'Great job! You\'re meeting your sleep goals.';
    } else if (totalDebtHours <= 2) {
      return 'You have a small sleep debt. Try to catch up this weekend.';
    } else if (totalDebtHours <= 5) {
      return 'You have moderate sleep debt. Prioritize sleep tonight.';
    } else {
      return 'You have significant sleep debt. Consider adjusting your schedule to get more rest.';
    }
  }
}

/// Use case for calculating sleep debt
/// Compares actual sleep vs sleep goal over a period
class CalculateSleepDebt {
  final SleepLogRepository sleepLogRepository;
  final UserRepository userRepository;

  CalculateSleepDebt({
    required this.sleepLogRepository,
    required this.userRepository,
  });

  /// Execute the use case
  /// [userId] - User ID to calculate for
  /// [days] - Number of days to analyze (default 7)
  /// Returns Either<Failure, SleepDebtResult>
  Future<Either<Failure, SleepDebtResult>> call({
    required String userId,
    int days = 7,
  }) async {
    if (userId.isEmpty) {
      return const Left(ValidationFailure('User ID cannot be empty'));
    }

    if (days <= 0) {
      return const Left(ValidationFailure('Days must be greater than 0'));
    }

    // Get user's sleep goal
    final goalResult = await userRepository.getSleepGoal(userId);
    if (goalResult.isLeft()) {
      return Left((goalResult as Left).value);
    }
    final sleepGoal = (goalResult as Right).value as SleepGoal;

    // Get recent sleep logs
    final logsResult = await sleepLogRepository.getRecentSleepLogs(
      userId: userId,
      days: days,
    );
    if (logsResult.isLeft()) {
      return Left((logsResult as Left).value);
    }
    final sleepLogs = (logsResult as Right).value as List<SleepLog>;

    if (sleepLogs.isEmpty) {
      return const Left(NotFoundFailure('No sleep logs found for analysis'));
    }

    // Calculate sleep debt
    double totalSleepHours = 0;
    for (var log in sleepLogs) {
      totalSleepHours += log.durationHours;
    }

    final averageSleepHours = totalSleepHours / sleepLogs.length;
    final targetTotalHours = sleepGoal.targetHours * sleepLogs.length;
    final totalDebtHours = targetTotalHours - totalSleepHours;

    return Right(SleepDebtResult(
      totalDebtHours: totalDebtHours,
      averageSleepHours: averageSleepHours,
      daysAnalyzed: sleepLogs.length,
      sleepLogs: sleepLogs,
      sleepGoal: sleepGoal,
    ));
  }
}
