// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sleep_log_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SleepLogDTO _$SleepLogDTOFromJson(Map<String, dynamic> json) {
  return _SleepLogDTO.fromJson(json);
}

/// @nodoc
mixin _$SleepLogDTO {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  DateTime get bedTime => throw _privateConstructorUsedError;
  DateTime get wakeTime => throw _privateConstructorUsedError;
  int get qualityRating => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  bool get isSynced => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SleepLogDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SleepLogDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SleepLogDTOCopyWith<SleepLogDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SleepLogDTOCopyWith<$Res> {
  factory $SleepLogDTOCopyWith(
          SleepLogDTO value, $Res Function(SleepLogDTO) then) =
      _$SleepLogDTOCopyWithImpl<$Res, SleepLogDTO>;
  @useResult
  $Res call(
      {String id,
      String userId,
      DateTime bedTime,
      DateTime wakeTime,
      int qualityRating,
      String? notes,
      bool isSynced,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$SleepLogDTOCopyWithImpl<$Res, $Val extends SleepLogDTO>
    implements $SleepLogDTOCopyWith<$Res> {
  _$SleepLogDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SleepLogDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? bedTime = null,
    Object? wakeTime = null,
    Object? qualityRating = null,
    Object? notes = freezed,
    Object? isSynced = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      bedTime: null == bedTime
          ? _value.bedTime
          : bedTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      wakeTime: null == wakeTime
          ? _value.wakeTime
          : wakeTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      qualityRating: null == qualityRating
          ? _value.qualityRating
          : qualityRating // ignore: cast_nullable_to_non_nullable
              as int,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      isSynced: null == isSynced
          ? _value.isSynced
          : isSynced // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SleepLogDTOImplCopyWith<$Res>
    implements $SleepLogDTOCopyWith<$Res> {
  factory _$$SleepLogDTOImplCopyWith(
          _$SleepLogDTOImpl value, $Res Function(_$SleepLogDTOImpl) then) =
      __$$SleepLogDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      DateTime bedTime,
      DateTime wakeTime,
      int qualityRating,
      String? notes,
      bool isSynced,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$SleepLogDTOImplCopyWithImpl<$Res>
    extends _$SleepLogDTOCopyWithImpl<$Res, _$SleepLogDTOImpl>
    implements _$$SleepLogDTOImplCopyWith<$Res> {
  __$$SleepLogDTOImplCopyWithImpl(
      _$SleepLogDTOImpl _value, $Res Function(_$SleepLogDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of SleepLogDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? bedTime = null,
    Object? wakeTime = null,
    Object? qualityRating = null,
    Object? notes = freezed,
    Object? isSynced = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$SleepLogDTOImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      bedTime: null == bedTime
          ? _value.bedTime
          : bedTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      wakeTime: null == wakeTime
          ? _value.wakeTime
          : wakeTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      qualityRating: null == qualityRating
          ? _value.qualityRating
          : qualityRating // ignore: cast_nullable_to_non_nullable
              as int,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      isSynced: null == isSynced
          ? _value.isSynced
          : isSynced // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SleepLogDTOImpl extends _SleepLogDTO {
  const _$SleepLogDTOImpl(
      {required this.id,
      required this.userId,
      required this.bedTime,
      required this.wakeTime,
      required this.qualityRating,
      this.notes,
      required this.isSynced,
      required this.createdAt,
      this.updatedAt})
      : super._();

  factory _$SleepLogDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$SleepLogDTOImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final DateTime bedTime;
  @override
  final DateTime wakeTime;
  @override
  final int qualityRating;
  @override
  final String? notes;
  @override
  final bool isSynced;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SleepLogDTO(id: $id, userId: $userId, bedTime: $bedTime, wakeTime: $wakeTime, qualityRating: $qualityRating, notes: $notes, isSynced: $isSynced, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SleepLogDTOImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.bedTime, bedTime) || other.bedTime == bedTime) &&
            (identical(other.wakeTime, wakeTime) ||
                other.wakeTime == wakeTime) &&
            (identical(other.qualityRating, qualityRating) ||
                other.qualityRating == qualityRating) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isSynced, isSynced) ||
                other.isSynced == isSynced) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, bedTime, wakeTime,
      qualityRating, notes, isSynced, createdAt, updatedAt);

  /// Create a copy of SleepLogDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SleepLogDTOImplCopyWith<_$SleepLogDTOImpl> get copyWith =>
      __$$SleepLogDTOImplCopyWithImpl<_$SleepLogDTOImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SleepLogDTOImplToJson(
      this,
    );
  }
}

abstract class _SleepLogDTO extends SleepLogDTO {
  const factory _SleepLogDTO(
      {required final String id,
      required final String userId,
      required final DateTime bedTime,
      required final DateTime wakeTime,
      required final int qualityRating,
      final String? notes,
      required final bool isSynced,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$SleepLogDTOImpl;
  const _SleepLogDTO._() : super._();

  factory _SleepLogDTO.fromJson(Map<String, dynamic> json) =
      _$SleepLogDTOImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  DateTime get bedTime;
  @override
  DateTime get wakeTime;
  @override
  int get qualityRating;
  @override
  String? get notes;
  @override
  bool get isSynced;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of SleepLogDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SleepLogDTOImplCopyWith<_$SleepLogDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
