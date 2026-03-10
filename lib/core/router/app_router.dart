import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sleep_tracker/features/auth/presentation/screens/login_screen.dart';
import 'package:sleep_tracker/features/auth/presentation/screens/signup_screen.dart';
import 'package:sleep_tracker/features/home/presentation/screens/home_screen.dart';
import 'package:sleep_tracker/features/onboarding/presentation/screens/notifications_screen.dart';
import 'package:sleep_tracker/features/onboarding/presentation/screens/sleep_goal_screen.dart';
import 'package:sleep_tracker/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:sleep_tracker/features/sleep_log/presentation/screens/sleep_log_entry_screen.dart';
import 'package:sleep_tracker/features/sleep_log/presentation/screens/sleep_history_screen.dart';
import 'package:sleep_tracker/features/profile/presentation/screens/profile_screen.dart';
import 'package:sleep_tracker/features/auth/providers/auth_providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isAuthPage = state.matchedLocation == '/login' ||
          state.matchedLocation == '/signup';
      final isOnboardingPage =
          state.matchedLocation.startsWith('/onboarding');

      return authState.when(
        data: (user) {
          if (user == null && !isAuthPage && !isOnboardingPage) {
            return '/login';
          }
          if (user != null && isAuthPage) {
            return '/home';
          }
          return null;
        },
        loading: () => null,
        error: (_, __) => '/login',
      );
    },
    routes: [
      // Onboarding Routes
      GoRoute(
        path: '/onboarding/welcome',
        name: 'onboarding-welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/onboarding/goals',
        name: 'onboarding-goals',
        builder: (context, state) => const SleepGoalScreen(),
      ),
      GoRoute(
        path: '/onboarding/permissions',
        name: 'onboarding-permissions',
        builder: (context, state) => const NotificationsScreen(),
      ),

      // Auth Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),

      // Main App Routes
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/sleep-log/new',
        name: 'new-sleep-log',
        builder: (context, state) => const SleepLogEntryScreen(),
      ),
      GoRoute(
        path: '/sleep-log/edit/:id',
        name: 'edit-sleep-log',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return SleepLogEntryScreen(sleepLogId: id);
        },
      ),
      GoRoute(
        path: '/history',
        name: 'history',
        builder: (context, state) => const SleepHistoryScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
