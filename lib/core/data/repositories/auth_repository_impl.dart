import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import '../../domain/entities/user_profile.dart';
import '../../domain/failures/failures.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';

/// Implementation of AuthRepository using Supabase
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, UserProfile>> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final user = await remoteDataSource.signUp(
        email: email,
        password: password,
        name: name,
      );

      // Create UserProfile from Supabase user
      final profile = UserProfile(
        id: user.id,
        email: user.email!,
        name: name,
        sleepGoalHours: 8.0, // Default sleep goal
        createdAt: DateTime.now(),
      );

      return Right(profile);
    } on supabase.AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserProfile>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final user = await remoteDataSource.signIn(
        email: email,
        password: password,
      );

      // Get user metadata
      final name = user.userMetadata?['name'] as String? ?? 'User';

      final profile = UserProfile(
        id: user.id,
        email: user.email!,
        name: name,
        sleepGoalHours: 8.0,
        createdAt: DateTime.parse(user.createdAt),
      );

      return Right(profile);
    } on supabase.AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await remoteDataSource.signOut();
      return const Right(null);
    } on supabase.AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserProfile>> getCurrentUser() async {
    try {
      final user = await remoteDataSource.getCurrentUser();
      
      if (user == null) {
        return const Left(AuthFailure('No authenticated user'));
      }

      final name = user.userMetadata?['name'] as String? ?? 'User';

      final profile = UserProfile(
        id: user.id,
        email: user.email!,
        name: name,
        sleepGoalHours: 8.0,
        createdAt: DateTime.parse(user.createdAt),
      );

      return Right(profile);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      final isAuth = await remoteDataSource.isAuthenticated();
      return isAuth;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword({
    required String email,
  }) async {
    try {
      await remoteDataSource.resetPassword(email);
      return const Right(null);
    } on supabase.AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<UserProfile?> authStateChanges() {
    try {
      return remoteDataSource.authStateChanges().map((authState) {
        final user = authState.session?.user;
        
        if (user == null) {
          return null;
        }

        final name = user.userMetadata?['name'] as String? ?? 'User';

        final profile = UserProfile(
          id: user.id,
          email: user.email!,
          name: name,
          sleepGoalHours: 8.0,
          createdAt: DateTime.parse(user.createdAt),
        );

        return profile;
      });
    } catch (e) {
      return Stream.value(null);
    }
  }
}
