import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'routes.dart';
import 'package:sleep_tracker/features/auth/providers/auth_providers.dart';
import 'package:sleep_tracker/features/auth/presentation/screens/login_screen.dart';
import 'package:sleep_tracker/features/auth/presentation/screens/signup_screen.dart';
import 'package:sleep_tracker/features/home/presentation/screens/dashboard_screen.dart';
import 'package:sleep_tracker/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:sleep_tracker/features/onboarding/presentation/screens/sleep_goal_screen.dart';
import 'package:sleep_tracker/features/onboarding/presentation/screens/notifications_screen.dart';

/// Provider for app router with auth redirect logic
final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    debugLogDiagnostics: true,
    initialLocation: Routes.onboardingWelcome,
    redirect: (context, state) {
      final isAuthPage = state.matchedLocation == Routes.login ||
          state.matchedLocation == Routes.signup;
      final isOnboardingPage =
          state.matchedLocation.startsWith('/onboarding');
      final isSplash = state.matchedLocation == Routes.splash;

      return authState.when(
        data: (user) {
          // From splash: authenticated → dashboard, otherwise → onboarding
          if (isSplash) {
            return user != null
                ? Routes.dashboard
                : Routes.onboardingWelcome;
          }
          // Unauthenticated users may freely access auth + onboarding pages
          if (user == null && !isAuthPage && !isOnboardingPage) {
            return Routes.login;
          }
          // Authenticated users shouldn't reach auth pages
          if (user != null && isAuthPage) {
            return Routes.dashboard;
          }
          return null;
        },
        loading: () => null,
        error: (_, __) => Routes.login,
      );
    },
    routes: [
      // Splash / initial route
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      // ── Auth ────────────────────────────────────────────────────────
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.signup,
        builder: (context, state) => const SignupScreen(),
      ),

      // ── Onboarding ──────────────────────────────────────────────────
      // /onboarding itself redirects to the first step
      GoRoute(
        path: Routes.onboarding,
        redirect: (_, __) => Routes.onboardingWelcome,
      ),
      GoRoute(
        path: Routes.onboardingWelcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: Routes.onboardingGoals,
        builder: (context, state) => const SleepGoalScreen(),
      ),
      GoRoute(
        path: Routes.onboardingPermissions,
        builder: (context, state) => const NotificationsScreen(),
      ),

      // ── Main app ────────────────────────────────────────────────────
      GoRoute(
        path: Routes.dashboard,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: Routes.sleepLog,
        builder: (context, state) => const SleepLogScreen(),
      ),
      GoRoute(
        path: Routes.sleepHistory,
        builder: (context, state) => const SleepHistoryScreen(),
      ),
      GoRoute(
        path: Routes.insights,
        builder: (context, state) => const InsightsScreen(),
      ),
      GoRoute(
        path: Routes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    errorBuilder: (context, state) => const ErrorScreen(),
  );
});

/// App router instance (for backward compatibility)
/// Note: Use appRouterProvider with ProviderScope for auth-aware routing.
final GoRouter appRouter = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: Routes.splash,
  routes: [
    // Splash / initial route
    GoRoute(
      path: Routes.splash,
      builder: (context, state) => const SplashScreen(),
    ),

    // ── Auth ──────────────────────────────────────────────────────────
    GoRoute(
      path: Routes.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: Routes.signup,
      builder: (context, state) => const SignupScreen(),
    ),

    // ── Onboarding ────────────────────────────────────────────────────
    GoRoute(
      path: Routes.onboarding,
      redirect: (_, __) => Routes.onboardingWelcome,
    ),
    GoRoute(
      path: Routes.onboardingWelcome,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: Routes.onboardingGoals,
      builder: (context, state) => const SleepGoalScreen(),
    ),
    GoRoute(
      path: Routes.onboardingPermissions,
      builder: (context, state) => const NotificationsScreen(),
    ),

    // ── Main app ──────────────────────────────────────────────────────
    GoRoute(
      path: Routes.dashboard,
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: Routes.sleepLog,
      builder: (context, state) => const SleepLogScreen(),
    ),
    GoRoute(
      path: Routes.sleepHistory,
      builder: (context, state) => const SleepHistoryScreen(),
    ),
    GoRoute(
      path: Routes.insights,
      builder: (context, state) => const InsightsScreen(),
    ),
    GoRoute(
      path: Routes.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
  errorBuilder: (context, state) => const ErrorScreen(),
);

// Placeholder screens (will be replaced with actual implementations)
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

class SleepLogScreen extends StatelessWidget {
  const SleepLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Sleep Log Screen')),
    );
  }
}

class SleepHistoryScreen extends StatelessWidget {
  const SleepHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Sleep History Screen')),
    );
  }
}

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Insights Screen')),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Settings Screen')),
    );
  }
}

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Error: Page not found')),
    );
  }
}
