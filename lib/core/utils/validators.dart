/// Validation utility functions
class Validators {
  Validators._();

  /// Email regex pattern
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  /// Validate email format
  static String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required';
    }
    if (!_emailRegex.hasMatch(email)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  /// Validate password
  static String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password is required';
    }
    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  /// Validate required field
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Validate sleep quality rating (1-5)
  static String? validateSleepQuality(int? rating) {
    if (rating == null) {
      return 'Please rate your sleep quality';
    }
    if (rating < 1 || rating > 5) {
      return 'Rating must be between 1 and 5';
    }
    return null;
  }

  /// Validate sleep duration
  static String? validateSleepDuration(double? hours) {
    if (hours == null) {
      return 'Sleep duration is required';
    }
    if (hours < 0.5) {
      return 'Sleep duration must be at least 30 minutes';
    }
    if (hours > 16) {
      return 'Sleep duration cannot exceed 16 hours';
    }
    return null;
  }

  /// Validate age
  static String? validateAge(int? age) {
    if (age == null) {
      return 'Age is required';
    }
    if (age < 1 || age > 120) {
      return 'Please enter a valid age';
    }
    return null;
  }

  /// Validate wake time is after bed time
  static String? validateWakeTime(DateTime bedTime, DateTime wakeTime) {
    if (wakeTime.isBefore(bedTime)) {
      return 'Wake time must be after bed time';
    }
    final duration = wakeTime.difference(bedTime);
    if (duration.inHours > 16) {
      return 'Sleep duration cannot exceed 16 hours';
    }
    return null;
  }
}
