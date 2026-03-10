import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:sleep_tracker/core/domain/entities/user_profile.dart';
import 'package:sleep_tracker/core/domain/repositories/auth_repository.dart';
import 'package:sleep_tracker/core/domain/failures/failures.dart';
import 'package:sleep_tracker/core/data/mock/mock_data.dart';

/// Mock authentication repository for development without backend
class MockAuthRepository implements AuthRepository {
  UserProfile? _currentUser;
  final _authStateController = StreamController<UserProfile?>.broadcast();

  MockAuthRepository() {
    // Auto-login with mock user for development
    _currentUser = MockData.mockUser;
    _authStateController.add(_currentUser);
  }

  @override
  Stream<UserProfile?> authStateChanges() {
    return _authStateController.stream;
  }

  @override
  Future<Either<Failure, UserProfile>> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 100)); // Simulate network delay
    
    if (_currentUser == null) {
      return const Left(AuthFailure('No authenticated user'));
    }
    return Right(_currentUser!);
  }

  @override
  Future<bool> isAuthenticated() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return _currentUser != null;
  }

  @override
  Future<Either<Failure, void>> resetPassword({required String email}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Mock: always succeed
    return const Right(null);
  }

  @override
  Future<Either<Failure, UserProfile>> signIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate network delay

    // Mock: accept any email/password for demo
    _currentUser = MockData.mockUser.copyWith(email: email);
    _authStateController.add(_currentUser);
    
    return Right(_currentUser!);
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    _currentUser = null;
    _authStateController.add(null);
    
    return const Right(null);
  }

  @override
  Future<Either<Failure, UserProfile>> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000)); // Simulate network delay

    // Mock: create new user
    _currentUser = UserProfile(
      id: 'mock-user-${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      name: name,
      sleepGoalHours: 8.0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _authStateController.add(_currentUser);
    
    return Right(_currentUser!);
  }

  void dispose() {
    _authStateController.close();
  }
}
