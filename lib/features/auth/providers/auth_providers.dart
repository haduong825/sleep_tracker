import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sleep_tracker/core/domain/entities/user_profile.dart';
import 'package:sleep_tracker/core/providers/repository_providers.dart';

/// Auth State Stream Provider
final authStateProvider = StreamProvider<UserProfile?>((ref) async* {
  final authRepo = ref.watch(authRepositoryProvider);
  // Yield current user immediately (broadcast stream may have already emitted)
  final result = await authRepo.getCurrentUser();
  yield result.fold((f) => null, (user) => user);
  // Then listen to ongoing auth state changes (sign in / sign out)
  yield* authRepo.authStateChanges();
});

/// Is Authenticated Provider
final isAuthenticatedProvider = FutureProvider<bool>((ref) async {
  final authRepo = ref.watch(authRepositoryProvider);
  return await authRepo.isAuthenticated();
});

/// Current User Provider
final currentUserProvider = FutureProvider<UserProfile?>((ref) async {
  final authRepo = ref.watch(authRepositoryProvider);
  final result = await authRepo.getCurrentUser();
  
  return result.fold(
    (failure) => null,
    (user) => user,
  );
});
