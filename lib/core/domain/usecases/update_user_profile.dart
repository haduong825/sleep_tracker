import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/user_profile.dart';
import '../repositories/user_repository.dart';

/// Use case for updating user profile
class UpdateUserProfile {
  final UserRepository repository;

  UpdateUserProfile(this.repository);

  /// Execute the use case
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> call(UserProfile profile) async {
    // Validate profile
    if (profile.id.isEmpty) {
      return const Left(ValidationFailure('User ID cannot be empty'));
    }

    if (profile.email.isEmpty) {
      return const Left(ValidationFailure('Email cannot be empty'));
    }

    if (profile.age != null && (profile.age! < 1 || profile.age! > 150)) {
      return const Left(ValidationFailure('Age must be between 1 and 150'));
    }

    if (profile.sleepGoalHours < 1 || profile.sleepGoalHours > 16) {
      return const Left(ValidationFailure('Sleep goal must be between 1 and 16 hours'));
    }

    // Delegate to repository
    return await repository.updateUserProfile(profile);
  }
}
