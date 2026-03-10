import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/user_profile.dart';
import '../repositories/auth_repository.dart';

/// Use case for user sign up
class SignUp {
  final AuthRepository repository;

  SignUp(this.repository);

  /// Execute the use case
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> call({
    required String email,
    required String password,
    required String name,
  }) async {
    // Validate inputs
    if (email.isEmpty) {
      return const Left(ValidationFailure('Email cannot be empty'));
    }

    if (password.isEmpty) {
      return const Left(ValidationFailure('Password cannot be empty'));
    }

    if (password.length < 6) {
      return const Left(ValidationFailure('Password must be at least 6 characters'));
    }

    if (name.isEmpty) {
      return const Left(ValidationFailure('Name cannot be empty'));
    }

    // Delegate to repository
    return await repository.signUp(
      email: email,
      password: password,
      name: name,
    );
  }
}
