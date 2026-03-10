import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sleep_tracker/core/domain/repositories/auth_repository.dart';
import 'package:sleep_tracker/core/domain/repositories/sleep_log_repository.dart';
import 'package:sleep_tracker/core/domain/repositories/user_repository.dart';
import 'package:sleep_tracker/core/data/mock/mock_auth_repository.dart';
import 'package:sleep_tracker/core/data/mock/mock_sleep_log_repository.dart';
import 'package:sleep_tracker/core/data/mock/mock_user_repository.dart';

/// Auth Repository Provider (using mock for development)
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository();
});

/// Sleep Log Repository Provider (using mock for development)
final sleepLogRepositoryProvider = Provider<SleepLogRepository>((ref) {
  return MockSleepLogRepository();
});

/// User Repository Provider (using mock for development)
final userRepositoryProvider = Provider<UserRepository>((ref) {
  return MockUserRepository();
});
