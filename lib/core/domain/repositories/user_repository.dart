import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/user_profile.dart';
import '../entities/sleep_goal.dart';

/// User profile repository interface
abstract class UserRepository {
  /// Get user profile by ID
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> getUserProfile(String userId);

  /// Update user profile
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> updateUserProfile(UserProfile profile);

  /// Create user profile (after signup)
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> createUserProfile(UserProfile profile);

  /// Delete user profile
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> deleteUserProfile(String userId);

  /// Get user's sleep goal
  /// Returns Either<Failure, SleepGoal>
  Future<Either<Failure, SleepGoal>> getSleepGoal(String userId);

  /// Update user's sleep goal
  /// Returns Either<Failure, SleepGoal>
  Future<Either<Failure, SleepGoal>> updateSleepGoal(SleepGoal goal);
}
