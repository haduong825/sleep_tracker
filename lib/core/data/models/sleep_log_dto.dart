import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/sleep_log.dart';

part 'sleep_log_dto.freezed.dart';
part 'sleep_log_dto.g.dart';

/// Data Transfer Object for SleepLog
/// Used for JSON serialization/deserialization with database and API
@freezed
class SleepLogDTO with _$SleepLogDTO {
  const SleepLogDTO._();

  const factory SleepLogDTO({
    required String id,
    required String userId,
    required DateTime bedTime,
    required DateTime wakeTime,
    required int qualityRating,
    String? notes,
    required bool isSynced,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _SleepLogDTO;

  /// Convert from JSON
  factory SleepLogDTO.fromJson(Map<String, dynamic> json) =>
      _$SleepLogDTOFromJson(json);

  /// Convert to domain entity
  SleepLog toDomain() {
    return SleepLog(
      id: id,
      userId: userId,
      bedTime: bedTime,
      wakeTime: wakeTime,
      qualityRating: qualityRating,
      notes: notes,
      isSynced: isSynced,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Convert from domain entity
  static SleepLogDTO fromDomain(SleepLog sleepLog) {
    return SleepLogDTO(
      id: sleepLog.id,
      userId: sleepLog.userId,
      bedTime: sleepLog.bedTime,
      wakeTime: sleepLog.wakeTime,
      qualityRating: sleepLog.qualityRating,
      notes: sleepLog.notes,
      isSynced: sleepLog.isSynced,
      createdAt: sleepLog.createdAt,
      updatedAt: sleepLog.updatedAt,
    );
  }
}
