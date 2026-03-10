import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/user_profile.dart';
import '../repositories/auth_repository.dart';

/// Use case for user sign in
class SignIn {
  final AuthRepository repository;

  SignIn(this.repository);

  /// Execute the use case
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> call({
    required String email,
    required String password,
  }) async {
    // Validate inputs
    if (email.isEmpty) {
      return const Left(ValidationFailure('Email cannot be empty'));
    }

    if (password.isEmpty) {
      return const Left(ValidationFailure('Password cannot be empty'));
    }

    // Delegate to repository
    return await repository.signIn(
      email: email,
      password: password,
    );
  }
}
