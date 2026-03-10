import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/user_profile_dto.dart';
import '../../models/sleep_goal_dto.dart';

/// Remote data source for UserProfile using Supabase
class UserRemoteDataSource {
  final SupabaseClient client;

  UserRemoteDataSource(this.client);

  static const String userTableName = 'user_profiles';
  static const String goalTableName = 'sleep_goals';

  /// Get user profile
  Future<UserProfileDTO?> getUserProfile(String userId) async {
    final response = await client
        .from(userTableName)
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (response == null) return null;

    return UserProfileDTO.fromJson(response);
  }

  /// Create user profile
  Future<UserProfileDTO> createUserProfile(UserProfileDTO profile) async {
    final data = profile.toJson();
    data['created_at'] = profile.createdAt.toIso8601String();
    if (profile.updatedAt != null) {
      data['updated_at'] = profile.updatedAt!.toIso8601String();
    }

    final response = await client
        .from(userTableName)
        .insert(data)
        .select()
        .single();

    return UserProfileDTO.fromJson(response);
  }

  /// Update user profile
  Future<void> updateUserProfile(UserProfileDTO profile) async {
    final data = profile.toJson();
    data['created_at'] = profile.createdAt.toIso8601String();
    if (profile.updatedAt != null) {
      data['updated_at'] = profile.updatedAt!.toIso8601String();
    }

    await client
        .from(userTableName)
        .update(data)
        .eq('id', profile.id);
  }

  /// Delete user profile
  Future<void> deleteUserProfile(String userId) async {
    await client
        .from(userTableName)
        .delete()
        .eq('id', userId);
  }

  /// Get sleep goal
  Future<SleepGoalDTO?> getSleepGoal(String userId) async {
    final response = await client
        .from(goalTableName)
        .select()
        .eq('user_id', userId)
        .maybeSingle();

    if (response == null) return null;

    // Handle DateTime fields
    if (response['bed_time_goal'] != null) {
      response['bedTimeGoal'] = response['bed_time_goal'];
    }
    if (response['wake_time_goal'] != null) {
      response['wakeTimeGoal'] = response['wake_time_goal'];
    }

    return SleepGoalDTO.fromJson(response);
  }

  /// Update sleep goal
  Future<void> updateSleepGoal(SleepGoalDTO goal) async {
    final data = goal.toJson();
    data['bed_time_goal'] = goal.bedTimeGoal.toIso8601String();
    data['wake_time_goal'] = goal.wakeTimeGoal.toIso8601String();
    data['created_at'] = goal.createdAt.toIso8601String();
    if (goal.updatedAt != null) {
      data['updated_at'] = goal.updatedAt!.toIso8601String();
    }

    await client
        .from(goalTableName)
        .upsert(data);
  }
}
