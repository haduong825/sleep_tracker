import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sleep_tracker/core/domain/usecases/sign_in.dart';
import 'package:sleep_tracker/core/domain/usecases/sign_up.dart';
import 'package:sleep_tracker/core/domain/usecases/create_sleep_log.dart';
// import 'package:sleep_tracker/core/domain/usecases/update_sleep_log.dart'; // TODO: Create this use case
import 'package:sleep_tracker/core/domain/usecases/get_recent_sleep_logs.dart';
import 'package:sleep_tracker/core/domain/usecases/calculate_sleep_debt.dart';
import 'package:sleep_tracker/core/domain/usecases/update_user_profile.dart';
import 'package:sleep_tracker/core/domain/usecases/update_sleep_goal.dart';
import 'package:sleep_tracker/core/providers/repository_providers.dart';

/// Sign In Use Case Provider
final signInUseCaseProvider = Provider<SignIn>((ref) {
  return SignIn(ref.watch(authRepositoryProvider));
});

/// Sign Up Use Case Provider
final signUpUseCaseProvider = Provider<SignUp>((ref) {
  return SignUp(ref.watch(authRepositoryProvider));
});

/// Create Sleep Log Use Case Provider
final createSleepLogUseCaseProvider = Provider<CreateSleepLog>((ref) {
  return CreateSleepLog(ref.watch(sleepLogRepositoryProvider));
});

/// Update Sleep Log Use Case Provider
// TODO: Create UpdateSleepLog use case
// final updateSleepLogUseCaseProvider = Provider<UpdateSleepLog>((ref) {
//   return UpdateSleepLog(ref.watch(sleepLogRepositoryProvider));
// });

/// Get Recent Sleep Logs Use Case Provider
final getRecentSleepLogsUseCaseProvider = Provider<GetRecentSleepLogs>((ref) {
  return GetRecentSleepLogs(ref.watch(sleepLogRepositoryProvider));
});

/// Calculate Sleep Debt Use Case Provider
final calculateSleepDebtUseCaseProvider = Provider<CalculateSleepDebt>((ref) {
  return CalculateSleepDebt(
    sleepLogRepository: ref.watch(sleepLogRepositoryProvider),
    userRepository: ref.watch(userRepositoryProvider),
  );
});

/// Update User Profile Use Case Provider
final updateUserProfileUseCaseProvider = Provider<UpdateUserProfile>((ref) {
  return UpdateUserProfile(ref.watch(userRepositoryProvider));
});

/// Update Sleep Goal Use Case Provider
final updateSleepGoalUseCaseProvider = Provider<UpdateSleepGoal>((ref) {
  return UpdateSleepGoal(ref.watch(userRepositoryProvider));
});
