import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/sleep_goal.dart';

part 'sleep_goal_dto.freezed.dart';
part 'sleep_goal_dto.g.dart';

/// Data Transfer Object for SleepGoal
@freezed
class SleepGoalDTO with _$SleepGoalDTO {
  const SleepGoalDTO._();

  const factory SleepGoalDTO({
    required String id,
    required String userId,
    required double targetHours,
    required DateTime bedTimeGoal,
    required DateTime wakeTimeGoal,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _SleepGoalDTO;

  /// Convert from JSON
  factory SleepGoalDTO.fromJson(Map<String, dynamic> json) =>
      _$SleepGoalDTOFromJson(json);

  /// Convert to domain entity
  SleepGoal toDomain() {
    return SleepGoal(
      id: id,
      userId: userId,
      targetHours: targetHours,
      bedTimeGoal: bedTimeGoal,
      wakeTimeGoal: wakeTimeGoal,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Convert from domain entity
  static SleepGoalDTO fromDomain(SleepGoal goal) {
    return SleepGoalDTO(
      id: goal.id,
      userId: goal.userId,
      targetHours: goal.targetHours,
      bedTimeGoal: goal.bedTimeGoal,
      wakeTimeGoal: goal.wakeTimeGoal,
      createdAt: goal.createdAt,
      updatedAt: goal.updatedAt,
    );
  }
}
