import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../../utils/constants.dart';

/// Database helper for SQLite operations
class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, AppConstants.databaseName);

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create user_profiles table
    await db.execute('''
      CREATE TABLE user_profiles (
        id TEXT PRIMARY KEY,
        email TEXT NOT NULL,
        name TEXT NOT NULL,
        age INTEGER,
        sleep_goal_hours REAL NOT NULL,
        created_at TEXT NOT NULL,
        updated_at TEXT
      )
    ''');

    // Create sleep_logs table
    await db.execute('''
      CREATE TABLE sleep_logs (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        bed_time TEXT NOT NULL,
        wake_time TEXT NOT NULL,
        quality_rating INTEGER NOT NULL,
        notes TEXT,
        is_synced INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL,
        updated_at TEXT,
        FOREIGN KEY (user_id) REFERENCES user_profiles(id) ON DELETE CASCADE
      )
    ''');

    // Create sleep_goals table
    await db.execute('''
      CREATE TABLE sleep_goals (
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        target_hours REAL NOT NULL,
        bed_time_goal TEXT,
        wake_time_goal TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT,
        FOREIGN KEY (user_id) REFERENCES user_profiles(id) ON DELETE CASCADE
      )
    ''');

    // Create indexes for better query performance
    await db.execute(
      'CREATE INDEX idx_sleep_logs_user_id ON sleep_logs(user_id)',
    );
    await db.execute(
      'CREATE INDEX idx_sleep_logs_bed_time ON sleep_logs(bed_time)',
    );
    await db.execute(
      'CREATE INDEX idx_sleep_logs_is_synced ON sleep_logs(is_synced)',
    );
    await db.execute(
      'CREATE INDEX idx_sleep_goals_user_id ON sleep_goals(user_id)',
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle database migrations here
    // For now, we'll just recreate tables (only for development)
    if (oldVersion < newVersion) {
      // Add migration logic here when needed
    }
  }

  /// Clear all data from the database (useful for logout)
  Future<void> clearAllData() async {
    final db = await database;
    await db.delete('sleep_logs');
    await db.delete('sleep_goals');
    await db.delete('user_profiles');
  }

  /// Close the database
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}
