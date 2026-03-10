import 'package:sleep_tracker/core/domain/entities/sleep_log.dart';
import 'package:sleep_tracker/core/domain/entities/user_profile.dart';
import 'package:sleep_tracker/core/domain/entities/sleep_goal.dart';

/// Mock data for development and presentation
class MockData {
  // Mock user profile
  static final mockUser = UserProfile(
    id: 'mock-user-001',
    email: 'demo@sleeptracker.com',
    name: 'Alex Chen',
    sleepGoalHours: 8.0,
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime.now(),
  );

  // Mock sleep goal
  static final mockSleepGoal = SleepGoal(
    id: 'goal-001',
    userId: 'mock-user-001',
    targetHours: 8.0,
    bedTimeGoal: DateTime(2026, 1, 1, 22, 30), // 10:30 PM
    wakeTimeGoal: DateTime(2026, 1, 2, 6, 30), // 6:30 AM next day
    createdAt: DateTime(2026, 1, 1),
  );

  // Mock sleep logs for the past 7 days
  static List<SleepLog> generateMockSleepLogs() {
    final now = DateTime.now();
    final logs = <SleepLog>[];

    for (int i = 0; i < 7; i++) {
      final date = now.subtract(Duration(days: i));
      final bedTime = DateTime(
        date.year,
        date.month,
        date.day - 1,
        22 + (i % 2), // Vary bed time: 22:00 or 23:00
        30 + (i * 5 % 60), // Vary minutes
      );
      final wakeTime = DateTime(
        date.year,
        date.month,
        date.day,
        6 + (i % 3), // Vary wake time: 6:00, 7:00, or 8:00
        15 + (i * 10 % 60), // Vary minutes
      );

      final quality = 6 + (i % 5); // Quality between 6-10

      logs.add(SleepLog(
        id: 'mock-log-00$i',
        userId: mockUser.id,
        bedTime: bedTime,
        wakeTime: wakeTime,
        qualityRating: quality,
        notes: _getRandomNote(i),
        createdAt: date,
      ));
    }

    return logs;
  }

  static String? _getRandomNote(int index) {
    final notes = [
      'Felt well rested',
      'Woke up a few times during the night',
      null, // Some logs have no notes
      'Had coffee late in the evening, affected sleep',
      'Great sleep quality!',
      null,
      'Stressed about work, took time to fall asleep',
    ];
    return index < notes.length ? notes[index] : null;
  }

  // Generate mock sleep logs for a specific date range
  static List<SleepLog> generateMockSleepLogsForRange({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    final logs = <SleepLog>[];
    var currentDate = startDate;
    var id = 0;

    while (currentDate.isBefore(endDate) || currentDate.isAtSameMomentAs(endDate)) {
      final bedTime = DateTime(
        currentDate.year,
        currentDate.month,
        currentDate.day - 1,
        22 + (id % 2),
        30 + (id * 5 % 60),
      );
      final wakeTime = DateTime(
        currentDate.year,
        currentDate.month,
        currentDate.day,
        6 + (id % 3),
        15 + (id * 10 % 60),
      );

      final quality = 6 + (id % 5);

      logs.add(SleepLog(
        id: 'mock-log-${id.toString().padLeft(3, '0')}',
        userId: mockUser.id,
        bedTime: bedTime,
        wakeTime: wakeTime,
        qualityRating: quality,
        notes: _getRandomNote(id),
        createdAt: currentDate,
      ));

      currentDate = currentDate.add(const Duration(days: 1));
      id++;
    }

    return logs;
  }

  // Calculate average sleep duration
  static double calculateAverageSleepDuration(List<SleepLog> logs) {
    if (logs.isEmpty) return 0.0;
    final total = logs.fold<double>(0.0, (sum, log) => sum + log.durationHours);
    return total / logs.length;
  }

  // Calculate average sleep quality
  static double calculateAverageSleepQuality(List<SleepLog> logs) {
    if (logs.isEmpty) return 0.0;
    final total = logs.fold<double>(0.0, (sum, log) => sum + log.qualityRating.toDouble());
    return total / logs.length;
  }

  // Calculate sleep debt
  static double calculateSleepDebt(List<SleepLog> logs, double targetHours) {
    final totalNeeded = logs.length * targetHours;
    final totalActual = logs.fold<double>(0.0, (sum, log) => sum + log.durationHours);
    return totalNeeded - totalActual;
  }
}
