import 'package:dartz/dartz.dart';
import '../failures/failures.dart';
import '../entities/user_profile.dart';

/// Authentication repository interface
/// Follows dependency inversion principle - domain defines the contract
abstract class AuthRepository {
  /// Sign up with email and password
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> signUp({
    required String email,
    required String password,
    required String name,
  });

  /// Sign in with email and password
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> signIn({
    required String email,
    required String password,
  });

  /// Sign out current user
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> signOut();

  /// Get current authenticated user
  /// Returns Either<Failure, UserProfile>
  Future<Either<Failure, UserProfile>> getCurrentUser();

  /// Check if user is authenticated
  /// Returns true if user is signed in
  Future<bool> isAuthenticated();

  /// Send password reset email
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> resetPassword({
    required String email,
  });

  /// Listen to authentication state changes
  /// Returns stream of optional UserProfile
  Stream<UserProfile?> authStateChanges();
}
