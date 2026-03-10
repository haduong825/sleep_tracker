// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserProfileDTO _$UserProfileDTOFromJson(Map<String, dynamic> json) {
  return _UserProfileDTO.fromJson(json);
}

/// @nodoc
mixin _$UserProfileDTO {
  String get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  int? get age => throw _privateConstructorUsedError;
  double get sleepGoalHours => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this UserProfileDTO to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserProfileDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProfileDTOCopyWith<UserProfileDTO> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileDTOCopyWith<$Res> {
  factory $UserProfileDTOCopyWith(
          UserProfileDTO value, $Res Function(UserProfileDTO) then) =
      _$UserProfileDTOCopyWithImpl<$Res, UserProfileDTO>;
  @useResult
  $Res call(
      {String id,
      String email,
      String? name,
      int? age,
      double sleepGoalHours,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$UserProfileDTOCopyWithImpl<$Res, $Val extends UserProfileDTO>
    implements $UserProfileDTOCopyWith<$Res> {
  _$UserProfileDTOCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProfileDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? name = freezed,
    Object? age = freezed,
    Object? sleepGoalHours = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int?,
      sleepGoalHours: null == sleepGoalHours
          ? _value.sleepGoalHours
          : sleepGoalHours // ignore: cast_nullable_to_non_nullable
              as double,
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
abstract class _$$UserProfileDTOImplCopyWith<$Res>
    implements $UserProfileDTOCopyWith<$Res> {
  factory _$$UserProfileDTOImplCopyWith(_$UserProfileDTOImpl value,
          $Res Function(_$UserProfileDTOImpl) then) =
      __$$UserProfileDTOImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String email,
      String? name,
      int? age,
      double sleepGoalHours,
      DateTime createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$UserProfileDTOImplCopyWithImpl<$Res>
    extends _$UserProfileDTOCopyWithImpl<$Res, _$UserProfileDTOImpl>
    implements _$$UserProfileDTOImplCopyWith<$Res> {
  __$$UserProfileDTOImplCopyWithImpl(
      _$UserProfileDTOImpl _value, $Res Function(_$UserProfileDTOImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserProfileDTO
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? name = freezed,
    Object? age = freezed,
    Object? sleepGoalHours = null,
    Object? createdAt = null,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UserProfileDTOImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      age: freezed == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as int?,
      sleepGoalHours: null == sleepGoalHours
          ? _value.sleepGoalHours
          : sleepGoalHours // ignore: cast_nullable_to_non_nullable
              as double,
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
class _$UserProfileDTOImpl extends _UserProfileDTO {
  const _$UserProfileDTOImpl(
      {required this.id,
      required this.email,
      this.name,
      this.age,
      required this.sleepGoalHours,
      required this.createdAt,
      this.updatedAt})
      : super._();

  factory _$UserProfileDTOImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProfileDTOImplFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  final String? name;
  @override
  final int? age;
  @override
  final double sleepGoalHours;
  @override
  final DateTime createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'UserProfileDTO(id: $id, email: $email, name: $name, age: $age, sleepGoalHours: $sleepGoalHours, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileDTOImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.sleepGoalHours, sleepGoalHours) ||
                other.sleepGoalHours == sleepGoalHours) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, email, name, age, sleepGoalHours, createdAt, updatedAt);

  /// Create a copy of UserProfileDTO
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileDTOImplCopyWith<_$UserProfileDTOImpl> get copyWith =>
      __$$UserProfileDTOImplCopyWithImpl<_$UserProfileDTOImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProfileDTOImplToJson(
      this,
    );
  }
}

abstract class _UserProfileDTO extends UserProfileDTO {
  const factory _UserProfileDTO(
      {required final String id,
      required final String email,
      final String? name,
      final int? age,
      required final double sleepGoalHours,
      required final DateTime createdAt,
      final DateTime? updatedAt}) = _$UserProfileDTOImpl;
  const _UserProfileDTO._() : super._();

  factory _UserProfileDTO.fromJson(Map<String, dynamic> json) =
      _$UserProfileDTOImpl.fromJson;

  @override
  String get id;
  @override
  String get email;
  @override
  String? get name;
  @override
  int? get age;
  @override
  double get sleepGoalHours;
  @override
  DateTime get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of UserProfileDTO
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProfileDTOImplCopyWith<_$UserProfileDTOImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
