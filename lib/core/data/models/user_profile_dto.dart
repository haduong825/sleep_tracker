import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_profile.dart';

part 'user_profile_dto.freezed.dart';
part 'user_profile_dto.g.dart';

/// Data Transfer Object for UserProfile
@freezed
class UserProfileDTO with _$UserProfileDTO {
  const UserProfileDTO._();

  const factory UserProfileDTO({
    required String id,
    required String email,
    String? name,
    int? age,
    required double sleepGoalHours,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _UserProfileDTO;

  /// Convert from JSON
  factory UserProfileDTO.fromJson(Map<String, dynamic> json) =>
      _$UserProfileDTOFromJson(json);

  /// Convert to domain entity
  UserProfile toDomain() {
    return UserProfile(
      id: id,
      email: email,
      name: name,
      age: age,
      sleepGoalHours: sleepGoalHours,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Convert from domain entity
  static UserProfileDTO fromDomain(UserProfile profile) {
    return UserProfileDTO(
      id: profile.id,
      email: profile.email,
      name: profile.name,
      age: profile.age,
      sleepGoalHours: profile.sleepGoalHours,
      createdAt: profile.createdAt,
      updatedAt: profile.updatedAt,
    );
  }
}
