import 'package:intl/intl.dart';

/// Date and time utility functions
class DateHelpers {
  DateHelpers._();

  /// Format DateTime to readable date string (e.g., "Jan 15, 2026")
  static String formatDate(DateTime date) {
    return DateFormat('MMM d, y').format(date);
  }

  /// Format DateTime to time string (e.g., "10:30 PM")
  static String formatTime(DateTime time) {
    return DateFormat.jm().format(time);
  }

  /// Format DateTime to both date and time (e.g., "Jan 15, 2026 10:30 PM")
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('MMM d, y h:mm a').format(dateTime);
  }

  /// Get start of day (midnight)
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Get end of day (23:59:59)
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }

  /// Check if two dates are the same day
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Get days between two dates
  static int daysBetween(DateTime start, DateTime end) {
    final from = startOfDay(start);
    final to = startOfDay(end);
    return to.difference(from).inDays;
  }

  /// Calculate sleep duration in hours
  static double calculateDurationHours(DateTime bedTime, DateTime wakeTime) {
    final duration = wakeTime.difference(bedTime);
    return duration.inMinutes / 60.0;
  }

  /// Format duration to readable string (e.g., "8h 30m")
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    return '${hours}h ${minutes}m';
  }

  /// Get list of dates for the past N days
  static List<DateTime> getPastDays(int days) {
    final today = DateTime.now();
    return List.generate(
      days,
      (index) => startOfDay(today.subtract(Duration(days: index))),
    );
  }

  /// Parse time string to DateTime (today's date with given time)
  static DateTime? parseTime(String time) {
    try {
      final format = DateFormat.jm();
      final parsedTime = format.parse(time);
      final now = DateTime.now();
      return DateTime(
        now.year,
        now.month,
        now.day,
        parsedTime.hour,
        parsedTime.minute,
      );
    } catch (e) {
      return null;
    }
  }
}
