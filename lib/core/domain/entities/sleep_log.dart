import 'package:freezed_annotation/freezed_annotation.dart';

part 'sleep_log.freezed.dart';
part 'sleep_log.g.dart';

@freezed
class SleepLog with _$SleepLog {
  const factory SleepLog({
    required String id,
    required String userId,
    required DateTime bedTime,
    required DateTime wakeTime,
    required int qualityRating,
    String? notes,
    required DateTime createdAt,
    DateTime? updatedAt,
    @Default(false) bool isSynced,
    @Default(false) bool needsSync,
  }) = _SleepLog;

  factory SleepLog.fromJson(Map<String, dynamic> json) =>
      _$SleepLogFromJson(json);
}

extension SleepLogX on SleepLog {
  /// Calculate sleep duration in hours
  double get durationHours {
    final duration = wakeTime.difference(bedTime);
    return duration.inMinutes / 60.0;
  }

  /// Check if sleep quality is good
  bool get isGoodQuality => qualityRating >= 4;

  /// Get formatted duration string
  String get formattedDuration {
    final hours = durationHours.floor();
    final minutes = ((durationHours - hours) * 60).round();
    return '${hours}h ${minutes}m';
  }
}
