import 'package:freezed_annotation/freezed_annotation.dart';

part 'sleep_goal.freezed.dart';
part 'sleep_goal.g.dart';

@freezed
class SleepGoal with _$SleepGoal {
  const factory SleepGoal({
    required String id,
    required String userId,
    required double targetHours,
    required DateTime bedTimeGoal,
    required DateTime wakeTimeGoal,
    @Default(true) bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _SleepGoal;

  factory SleepGoal.fromJson(Map<String, dynamic> json) =>
      _$SleepGoalFromJson(json);
}

extension SleepGoalX on SleepGoal {
  /// Get goal duration in hours
  double get goalDurationHours {
    final duration = wakeTimeGoal.difference(bedTimeGoal);
    return duration.inMinutes / 60.0;
  }

  /// Check if sleep duration meets or exceeds goal
  bool meetsGoal(double actualHours) => actualHours >= targetHours;

  /// Calculate deficit from goal
  double deficit(double actualHours) => targetHours - actualHours;
}
