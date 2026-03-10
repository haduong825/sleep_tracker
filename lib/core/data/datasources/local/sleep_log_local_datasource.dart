import 'package:sqflite/sqflite.dart';
import '../../models/sleep_log_dto.dart';

/// Local data source for SleepLog using SQLite
class SleepLogLocalDataSource {
  final Database database;

  SleepLogLocalDataSource(this.database);

  static const String tableName = 'sleep_logs';

  /// Create sleep log in local database
  Future<SleepLogDTO> createSleepLog(SleepLogDTO sleepLog) async {
    final data = sleepLog.toJson();
    // Convert DateTime to ISO8601 strings for SQLite
    data['bed_time'] = sleepLog.bedTime.toIso8601String();
    data['wake_time'] = sleepLog.wakeTime.toIso8601String();
    data['created_at'] = sleepLog.createdAt.toIso8601String();
    if (sleepLog.updatedAt != null) {
      data['updated_at'] = sleepLog.updatedAt!.toIso8601String();
    }
    data['is_synced'] = sleepLog.isSynced ? 1 : 0;

    await database.insert(
      tableName,
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    return sleepLog;
  }

  /// Get sleep log by ID
  Future<SleepLogDTO?> getSleepLog(String id) async {
    final List<Map<String, dynamic>> maps = await database.query(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isEmpty) return null;

    return _mapToDTO(maps.first);
  }

  /// Get sleep logs for a user
  Future<List<SleepLogDTO>> getSleepLogs({
    required String userId,
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    String whereClause = 'user_id = ?';
    List<dynamic> whereArgs = [userId];

    if (startDate != null) {
      whereClause += ' AND bed_time >= ?';
      whereArgs.add(startDate.toIso8601String());
    }

    if (endDate != null) {
      whereClause += ' AND bed_time <= ?';
      whereArgs.add(endDate.toIso8601String());
    }

    final List<Map<String, dynamic>> maps = await database.query(
      tableName,
      where: whereClause,
      whereArgs: whereArgs,
      orderBy: 'bed_time DESC',
      limit: limit,
    );

    return maps.map(_mapToDTO).toList();
  }

  /// Get recent sleep logs
  Future<List<SleepLogDTO>> getRecentSleepLogs({
    required String userId,
    required int days,
  }) async {
    final DateTime cutoffDate = DateTime.now().subtract(Duration(days: days));

    final List<Map<String, dynamic>> maps = await database.query(
      tableName,
      where: 'user_id = ? AND bed_time >= ?',
      whereArgs: [userId, cutoffDate.toIso8601String()],
      orderBy: 'bed_time DESC',
    );

    return maps.map(_mapToDTO).toList();
  }

  /// Update sleep log
  Future<void> updateSleepLog(SleepLogDTO sleepLog) async {
    final data = sleepLog.toJson();
    data['bed_time'] = sleepLog.bedTime.toIso8601String();
    data['wake_time'] = sleepLog.wakeTime.toIso8601String();
    data['created_at'] = sleepLog.createdAt.toIso8601String();
    if (sleepLog.updatedAt != null) {
      data['updated_at'] = sleepLog.updatedAt!.toIso8601String();
    }
    data['is_synced'] = sleepLog.isSynced ? 1 : 0;

    await database.update(
      tableName,
      data,
      where: 'id = ?',
      whereArgs: [sleepLog.id],
    );
  }

  /// Delete sleep log
  Future<void> deleteSleepLog(String id) async {
    await database.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Get unsynced sleep logs
  Future<List<SleepLogDTO>> getUnsyncedSleepLogs(String userId) async {
    final List<Map<String, dynamic>> maps = await database.query(
      tableName,
      where: 'user_id = ? AND is_synced = ?',
      whereArgs: [userId, 0],
      orderBy: 'created_at ASC',
    );

    return maps.map(_mapToDTO).toList();
  }

  /// Mark sleep log as synced
  Future<void> markAsSynced(String id) async {
    await database.update(
      tableName,
      {'is_synced': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Helper to convert database map to DTO
  SleepLogDTO _mapToDTO(Map<String, dynamic> map) {
    return SleepLogDTO(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      bedTime: DateTime.parse(map['bed_time'] as String),
      wakeTime: DateTime.parse(map['wake_time'] as String),
      qualityRating: map['quality_rating'] as int,
      notes: map['notes'] as String?,
      isSynced: (map['is_synced'] as int) == 1,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }
}
