import 'package:dartz/dartz.dart';
import 'package:sleep_tracker/core/domain/entities/sleep_goal.dart';
import 'package:sleep_tracker/core/domain/entities/user_profile.dart';
import 'package:sleep_tracker/core/domain/repositories/user_repository.dart';
import 'package:sleep_tracker/core/domain/failures/failures.dart';
import 'package:sleep_tracker/core/data/mock/mock_data.dart';

/// Mock user repository for development without backend
class MockUserRepository implements UserRepository {
  UserProfile? _userProfile = MockData.mockUser;
  SleepGoal? _sleepGoal = MockData.mockSleepGoal;

  @override
  Future<Either<Failure, SleepGoal>> getSleepGoal(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    if (_sleepGoal == null) {
      return const Left(DatabaseFailure('Sleep goal not found'));
    }
    
    return Right(_sleepGoal!);
  }

  @override
  Future<Either<Failure, UserProfile>> getUserProfile(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    
    if (_userProfile == null) {
      return const Left(DatabaseFailure('User profile not found'));
    }
    
    return Right(_userProfile!);
  }

  @override
  Future<Either<Failure, UserProfile>> createUserProfile(UserProfile profile) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _userProfile = profile.copyWith(createdAt: DateTime.now());
    return Right(_userProfile!);
  }
  
  @override
  Future<Either<Failure, void>> deleteUserProfile(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _userProfile = null;
    _sleepGoal = null;
    return const Right(null);
  }
  
  @override
  Future<Either<Failure, SleepGoal>> updateSleepGoal(SleepGoal goal) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _sleepGoal = goal;
    return Right(goal);
  }

  @override
  Future<Either<Failure, UserProfile>> updateUserProfile(
      UserProfile profile) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _userProfile = profile.copyWith(updatedAt: DateTime.now());
    return Right(_userProfile!);
  }

  // Helper methods for mock data management
  void resetMockData() {
    _userProfile = MockData.mockUser;
    _sleepGoal = MockData.mockSleepGoal;
  }

  UserProfile? getCurrentMockUser() => _userProfile;
  SleepGoal? getCurrentMockGoal() => _sleepGoal;
}
