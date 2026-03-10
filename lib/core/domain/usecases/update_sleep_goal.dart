import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/sleep_goal.dart';
import '../repositories/user_repository.dart';

/// Use case for updating user's sleep goal
class UpdateSleepGoal {
  final UserRepository repository;

  UpdateSleepGoal(this.repository);

  /// Execute the use case
  /// Returns Either<Failure, SleepGoal>
  Future<Either<Failure, SleepGoal>> call(SleepGoal goal) async {
    // Validate goal
    if (goal.userId.isEmpty) {
      return const Left(ValidationFailure('User ID cannot be empty'));
    }

    if (goal.targetHours < 1 || goal.targetHours > 16) {
      return const Left(ValidationFailure('Target hours must be between 1 and 16'));
    }

    // Delegate to repository
    return await repository.updateSleepGoal(goal);
  }
}
