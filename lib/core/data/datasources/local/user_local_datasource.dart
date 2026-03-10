import 'package:sqflite/sqflite.dart';
import '../../models/user_profile_dto.dart';
import '../../models/sleep_goal_dto.dart';

/// Local data source for UserProfile using SQLite
class UserLocalDataSource {
  final Database database;

  UserLocalDataSource(this.database);

  static const String userTableName = 'user_profiles';
  static const String goalTableName = 'sleep_goals';

  /// Get user profile
  Future<UserProfileDTO?> getUserProfile(String userId) async {
    final List<Map<String, dynamic>> maps = await database.query(
      userTableName,
      where: 'id = ?',
      whereArgs: [userId],
      limit: 1,
    );

    if (maps.isEmpty) return null;

    return _mapToUserProfileDTO(maps.first);
  }

  /// Create user profile
  Future<UserProfileDTO> createUserProfile(UserProfileDTO profile) async {
    final data = profile.toJson();
    data['created_at'] = profile.createdAt.toIso8601String();
    if (profile.updatedAt != null) {
      data['updated_at'] = profile.updatedAt!.toIso8601String();
    }

    await database.insert(
      userTableName,
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    return profile;
  }

  /// Update user profile
  Future<void> updateUserProfile(UserProfileDTO profile) async {
    final data = profile.toJson();
    data['created_at'] = profile.createdAt.toIso8601String();
    if (profile.updatedAt != null) {
      data['updated_at'] = profile.updatedAt!.toIso8601String();
    }

    await database.update(
      userTableName,
      data,
      where: 'id = ?',
      whereArgs: [profile.id],
    );
  }

  /// Delete user profile
  Future<void> deleteUserProfile(String userId) async {
    await database.delete(
      userTableName,
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  /// Get sleep goal
  Future<SleepGoalDTO?> getSleepGoal(String userId) async {
    final List<Map<String, dynamic>> maps = await database.query(
      goalTableName,
      where: 'user_id = ?',
      whereArgs: [userId],
      limit: 1,
    );

    if (maps.isEmpty) return null;

    return _mapToSleepGoalDTO(maps.first);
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

    await database.insert(
      goalTableName,
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Helper to convert database map to UserProfileDTO
  UserProfileDTO _mapToUserProfileDTO(Map<String, dynamic> map) {
    return UserProfileDTO(
      id: map['id'] as String,
      email: map['email'] as String,
      name: map['name'] as String,
      age: map['age'] as int?,
      sleepGoalHours: map['sleep_goal_hours'] as double,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }

  /// Helper to convert database map to SleepGoalDTO
  SleepGoalDTO _mapToSleepGoalDTO(Map<String, dynamic> map) {
    return SleepGoalDTO(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      targetHours: map['target_hours'] as double,
      bedTimeGoal: DateTime.parse(map['bed_time_goal'] as String),
      wakeTimeGoal: DateTime.parse(map['wake_time_goal'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }
}
