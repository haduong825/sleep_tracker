// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sleep_goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SleepGoal _$SleepGoalFromJson(Map<String, dynamic> json) {
  return _SleepGoal.fromJson(json);
}

/// @nodoc
mixin _$SleepGoal {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  double get targetHours => throw _privateConstructorUsedError;
  DateTime get bedTimeGoal => throw _privateConstructorUsedError;
  DateTime get wakeTimeGoal => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SleepGoal to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SleepGoal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SleepGoalCopyWith<SleepGoal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SleepGoalCopyWith<$Res> {
  factory $SleepGoalCopyWith(SleepGoal value, $Res Function(SleepGoal) then) =
      _$SleepGoalCopyWithImpl<$Res, SleepGoal>;
  @useResult
  $Res call(
      {String id,
      String userId,
      double targetHours,
      DateTime bedTimeGoal,
      DateTime wakeTimeGoal,
      bool isActive,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$SleepGoalCopyWithImpl<$Res, $Val extends SleepGoal>
    implements $SleepGoalCopyWith<$Res> {
  _$SleepGoalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SleepGoal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? targetHours = null,
    Object? bedTimeGoal = null,
    Object? wakeTimeGoal = null,
    Object? isActive = null,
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
      targetHours: null == targetHours
          ? _value.targetHours
          : targetHours // ignore: cast_nullable_to_non_nullable
              as double,
      bedTimeGoal: null == bedTimeGoal
          ? _value.bedTimeGoal
          : bedTimeGoal // ignore: cast_nullable_to_non_nullable
              as DateTime,
      wakeTimeGoal: null == wakeTimeGoal
          ? _value.wakeTimeGoal
          : wakeTimeGoal // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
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
abstract class _$$SleepGoalImplCopyWith<$Res>
    implements $SleepGoalCopyWith<$Res> {
  factory _$$SleepGoalImplCopyWith(
          _$SleepGoalImpl value, $Res Function(_$SleepGoalImpl) then) =
      __$$SleepGoalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      double targetHours,
      DateTime bedTimeGoal,
      DateTime wakeTimeGoal,
      bool isActive,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$SleepGoalImplCopyWithImpl<$Res>
    extends _$SleepGoalCopyWithImpl<$Res, _$SleepGoalImpl>
    implements _$$SleepGoalImplCopyWith<$Res> {
  __$$SleepGoalImplCopyWithImpl(
      _$SleepGoalImpl _value, $Res Function(_$SleepGoalImpl) _then)
      : super(_value, _then);

  /// Create a copy of SleepGoal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? targetHours = null,
    Object? bedTimeGoal = null,
    Object? wakeTimeGoal = null,
    Object? isActive = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$SleepGoalImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      targetHours: null == targetHours
          ? _value.targetHours
          : targetHours // ignore: cast_nullable_to_non_nullable
              as double,
      bedTimeGoal: null == bedTimeGoal
          ? _value.bedTimeGoal
          : bedTimeGoal // ignore: cast_nullable_to_non_nullable
              as DateTime,
      wakeTimeGoal: null == wakeTimeGoal
          ? _value.wakeTimeGoal
          : wakeTimeGoal // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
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
class _$SleepGoalImpl implements _SleepGoal {
  const _$SleepGoalImpl(
      {required this.id,
      required this.userId,
      required this.targetHours,
      required this.bedTimeGoal,
      required this.wakeTimeGoal,
      this.isActive = true,
      required this.createdAt,
      this.updatedAt});

  factory _$SleepGoalImpl.fromJson(Map<String, dynamic> json) =>
      _$$SleepGoalImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final double targetHours;
  @override
  final DateTime bedTimeGoal;
  @override
  final DateTime wakeTimeGoal;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SleepGoal(id: $id, userId: $userId, targetHours: $targetHours, bedTimeGoal: $bedTimeGoal, wakeTimeGoal: $wakeTimeGoal, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SleepGoalImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.targetHours, targetHours) ||
                other.targetHours == targetHours) &&
            (identical(other.bedTimeGoal, bedTimeGoal) ||
                other.bedTimeGoal == bedTimeGoal) &&
            (identical(other.wakeTimeGoal, wakeTimeGoal) ||
                other.wakeTimeGoal == wakeTimeGoal) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, targetHours,
      bedTimeGoal, wakeTimeGoal, isActive, createdAt, updatedAt);

  /// Create a copy of SleepGoal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SleepGoalImplCopyWith<_$SleepGoalImpl> get copyWith =>
      __$$SleepGoalImplCopyWithImpl<_$SleepGoalImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SleepGoalImplToJson(
      this,
    );
  }
}

abstract class _SleepGoal implements SleepGoal {
  const factory _SleepGoal(
      {required final String id,
      required final String userId,
      required final double targetHours,
      required final DateTime bedTimeGoal,
      required final DateTime wakeTimeGoal,
      final bool isActive,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$SleepGoalImpl;

  factory _SleepGoal.fromJson(Map<String, dynamic> json) =
      _$SleepGoalImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  double get targetHours;
  @override
  DateTime get bedTimeGoal;
  @override
  DateTime get wakeTimeGoal;
  @override
  bool get isActive;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of SleepGoal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SleepGoalImplCopyWith<_$SleepGoalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
