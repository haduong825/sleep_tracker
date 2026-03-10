/// Route names for navigation
class Routes {
  Routes._();

  // Auth routes
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';

  // Onboarding routes
  static const String onboarding = '/onboarding';
  static const String onboardingWelcome = '/onboarding/welcome';
  static const String onboardingGoals = '/onboarding/goals';
  static const String onboardingPermissions = '/onboarding/permissions';

  // Main app routes
  static const String dashboard = '/dashboard';
  static const String sleepLog = '/sleep-log';
  static const String sleepHistory = '/sleep-history';
  static const String insights = '/insights';
  static const String settings = '/settings';

  // Settings sub-routes
  static const String profile = '/settings/profile';
  static const String sleepGoals = '/settings/sleep-goals';
  static const String notifications = '/settings/notifications';
}
