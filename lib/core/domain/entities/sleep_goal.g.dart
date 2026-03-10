// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_goal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SleepGoalImpl _$$SleepGoalImplFromJson(Map<String, dynamic> json) =>
    _$SleepGoalImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      targetHours: (json['targetHours'] as num).toDouble(),
      bedTimeGoal: DateTime.parse(json['bedTimeGoal'] as String),
      wakeTimeGoal: DateTime.parse(json['wakeTimeGoal'] as String),
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$SleepGoalImplToJson(_$SleepGoalImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'targetHours': instance.targetHours,
      'bedTimeGoal': instance.bedTimeGoal.toIso8601String(),
      'wakeTimeGoal': instance.wakeTimeGoal.toIso8601String(),
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
