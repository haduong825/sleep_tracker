/// App-wide constants
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Sleep Tracker';
  static const String appVersion = '1.0.0';

  // Sleep Constants
  static const double defaultSleepGoalHours = 8.0;
  static const double minSleepHours = 0.5;
  static const double maxSleepHours = 16.0;
  static const int minSleepQualityRating = 1;
  static const int maxSleepQualityRating = 5;

  // Database
  static const String databaseName = 'sleep_tracker.db';
  static const int databaseVersion = 1;

  // API
  static const int apiTimeoutSeconds = 30;
  static const int syncRetryAttempts = 3;
  static const Duration syncRetryDelay = Duration(seconds: 5);

  // Date Format
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';

  // Pagination
  static const int defaultPageSize = 30;
  static const int maxPageSize = 100;

  // Onboarding
  static const String onboardingCompleteKey = 'onboarding_complete';
  static const String userIdKey = 'user_id';
}
