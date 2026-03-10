// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sleep_log_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SleepLogDTOImpl _$$SleepLogDTOImplFromJson(Map<String, dynamic> json) =>
    _$SleepLogDTOImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      bedTime: DateTime.parse(json['bedTime'] as String),
      wakeTime: DateTime.parse(json['wakeTime'] as String),
      qualityRating: (json['qualityRating'] as num).toInt(),
      notes: json['notes'] as String?,
      isSynced: json['isSynced'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$SleepLogDTOImplToJson(_$SleepLogDTOImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'bedTime': instance.bedTime.toIso8601String(),
      'wakeTime': instance.wakeTime.toIso8601String(),
      'qualityRating': instance.qualityRating,
      'notes': instance.notes,
      'isSynced': instance.isSynced,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
