import 'package:dartz/dartz.dart';
import '../../domain/entities/user_profile.dart';
import '../../domain/entities/sleep_goal.dart';
import '../../domain/failures/failures.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/local/user_local_datasource.dart';
import '../datasources/remote/user_remote_datasource.dart';
import '../models/user_profile_dto.dart';
import '../models/sleep_goal_dto.dart';

/// Implementation of UserRepository with offline-first approach
class UserRepositoryImpl implements UserRepository {
  final UserLocalDataSource localDataSource;
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, UserProfile>> getUserProfile(String userId) async {
    try {
      // Try local first
      final localProfile = await localDataSource.getUserProfile(userId);
      
      if (localProfile != null) {
        // Sync with remote in background
        _syncUserProfileInBackground(userId);
        return Right(localProfile.toDomain());
      }

      // Fetch from remote if not in local
      final remoteProfile = await remoteDataSource.getUserProfile(userId);
      
      if (remoteProfile == null) {
        return const Left(NotFoundFailure('User profile not found'));
      }

      // Save to local
      await localDataSource.createUserProfile(remoteProfile);
      
      return Right(remoteProfile.toDomain());
    } catch (e) {
      // If remote fails, try local as fallback
      try {
        final localProfile = await localDataSource.getUserProfile(userId);
        if (localProfile != null) {
          return Right(localProfile.toDomain());
        }
      } catch (_) {}
      
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserProfile>> updateUserProfile(UserProfile profile) async {
    try {
      final dto = UserProfileDTO.fromDomain(profile);
      
      // Update local immediately
      await localDataSource.updateUserProfile(dto);
      
      try {
        // Try to sync with remote
        await remoteDataSource.updateUserProfile(dto);
      } catch (e) {
        // If remote fails, local is already updated
        // Sync will happen later
      }
      
      return Right(profile);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserProfile>> createUserProfile(
    UserProfile profile,
  ) async {
    try {
      final dto = UserProfileDTO.fromDomain(profile);
      
      // Create in local
      await localDataSource.createUserProfile(dto);
      
      try {
        // Create in remote
        final remoteProfile = await remoteDataSource.createUserProfile(dto);
        
        // Update local with remote data
        await localDataSource.updateUserProfile(remoteProfile);
        
        return Right(remoteProfile.toDomain());
      } catch (e) {
        // If remote fails, return local version
        return Right(dto.toDomain());
      }
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteUserProfile(String userId) async {
    try {
      // Delete from local immediately
      await localDataSource.deleteUserProfile(userId);
      
      try {
        // Try to delete from remote
        await remoteDataSource.deleteUserProfile(userId);
      } catch (e) {
        // Silent fail for remote deletion
      }
      
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SleepGoal>> getSleepGoal(String userId) async {
    try {
      // Try local first
      final localGoal = await localDataSource.getSleepGoal(userId);
      
      if (localGoal != null) {
        // Sync with remote in background
        _syncSleepGoalInBackground(userId);
        return Right(localGoal.toDomain());
      }

      // Fetch from remote if not in local
      final remoteGoal = await remoteDataSource.getSleepGoal(userId);
      
      if (remoteGoal == null) {
        return const Left(NotFoundFailure('Sleep goal not found'));
      }

      // Save to local
      await localDataSource.updateSleepGoal(remoteGoal);
      
      return Right(remoteGoal.toDomain());
    } catch (e) {
      // If remote fails, try local as fallback
      try {
        final localGoal = await localDataSource.getSleepGoal(userId);
        if (localGoal != null) {
          return Right(localGoal.toDomain());
        }
      } catch (_) {}
      
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SleepGoal>> updateSleepGoal(SleepGoal goal) async {
    try {
      final dto = SleepGoalDTO.fromDomain(goal);
      
      // Update local immediately
      await localDataSource.updateSleepGoal(dto);
      
      try {
        // Try to sync with remote
        await remoteDataSource.updateSleepGoal(dto);
      } catch (e) {
        // If remote fails, local is already updated
      }
      
      return Right(goal);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  /// Background sync for user profile
  Future<void> _syncUserProfileInBackground(String userId) async {
    try {
      final remoteProfile = await remoteDataSource.getUserProfile(userId);
      if (remoteProfile != null) {
        await localDataSource.updateUserProfile(remoteProfile);
      }
    } catch (_) {
      // Silent fail for background sync
    }
  }

  /// Background sync for sleep goal
  Future<void> _syncSleepGoalInBackground(String userId) async {
    try {
      final remoteGoal = await remoteDataSource.getSleepGoal(userId);
      if (remoteGoal != null) {
        await localDataSource.updateSleepGoal(remoteGoal);
      }
    } catch (_) {
      // Silent fail for background sync
    }
  }
}
