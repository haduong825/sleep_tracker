import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required String email,
    String? name,
    int? age,
    required double sleepGoalHours,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}

extension UserProfileX on UserProfile {
  /// Get user's display name or email
  String get displayName => name?.isNotEmpty == true ? name! : email;

  /// Check if profile is complete
  bool get isComplete => name != null && age != null;
}
