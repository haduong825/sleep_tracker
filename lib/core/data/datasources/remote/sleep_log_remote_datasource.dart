import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/sleep_log_dto.dart';

/// Remote data source for SleepLog using Supabase
class SleepLogRemoteDataSource {
  final SupabaseClient client;

  SleepLogRemoteDataSource(this.client);

  static const String tableName = 'sleep_logs';

  /// Create sleep log in Supabase
  Future<SleepLogDTO> createSleepLog(SleepLogDTO sleepLog) async {
    final data = sleepLog.toJson();
    data['bed_time'] = sleepLog.bedTime.toIso8601String();
    data['wake_time'] = sleepLog.wakeTime.toIso8601String();
    data['created_at'] = sleepLog.createdAt.toIso8601String();
    if (sleepLog.updatedAt != null) {
      data['updated_at'] = sleepLog.updatedAt!.toIso8601String();
    }

    final response = await client
        .from(tableName)
        .insert(data)
        .select()
        .single();

    return SleepLogDTO.fromJson(response);
  }

  /// Get sleep log by ID
  Future<SleepLogDTO?> getSleepLog(String id) async {
    final response = await client
        .from(tableName)
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;

    return SleepLogDTO.fromJson(response);
  }

  /// Get sleep logs for a user
  Future<List<SleepLogDTO>> getSleepLogs({
    required String userId,
    int? limit,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    dynamic query = client
        .from(tableName)
        .select()
        .eq('user_id', userId);

    if (startDate != null) {
      query = query.gte('bed_time', startDate.toIso8601String());
    }

    if (endDate != null) {
      query = query.lte('bed_time', endDate.toIso8601String());
    }

    query = query.order('bed_time', ascending: false);

    if (limit != null) {
      query = query.limit(limit);
    }

    final response = await query;

    return (response as List)
        .map((json) => SleepLogDTO.fromJson(json))
        .toList();
  }

  /// Get recent sleep logs
  Future<List<SleepLogDTO>> getRecentSleepLogs({
    required String userId,
    required int days,
  }) async {
    final cutoffDate = DateTime.now().subtract(Duration(days: days));

    final response = await client
        .from(tableName)
        .select()
        .eq('user_id', userId)
        .gte('bed_time', cutoffDate.toIso8601String())
        .order('bed_time', ascending: false);

    return (response as List)
        .map((json) => SleepLogDTO.fromJson(json))
        .toList();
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

    await client
        .from(tableName)
        .update(data)
        .eq('id', sleepLog.id);
  }

  /// Delete sleep log
  Future<void> deleteSleepLog(String id) async {
    await client
        .from(tableName)
        .delete()
        .eq('id', id);
  }

  /// Sync multiple sleep logs
  Future<void> syncSleepLogs(List<SleepLogDTO> sleepLogs) async {
    final batch = sleepLogs.map((log) {
      final data = log.toJson();
      data['bed_time'] = log.bedTime.toIso8601String();
      data['wake_time'] = log.wakeTime.toIso8601String();
      data['created_at'] = log.createdAt.toIso8601String();
      if (log.updatedAt != null) {
        data['updated_at'] = log.updatedAt!.toIso8601String();
      }
      return data;
    }).toList();

    await client
        .from(tableName)
        .upsert(batch);
  }
}
