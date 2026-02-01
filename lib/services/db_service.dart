import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBService {
  static Database? _db;

  static Future<Database> get _database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'meal_app.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // ✅ Table 1: user profile
        await db.execute('''
          CREATE TABLE user_profile (
            id INTEGER PRIMARY KEY,
            sex TEXT,
            age INTEGER,
            height_cm REAL,
            weight_kg REAL,
            activity TEXT,
            goal TEXT,
            allergies TEXT,
            conditions TEXT
          )
        ''');

        // ✅ Table 2: last result (cached result)
        await db.execute('''
          CREATE TABLE last_result (
            id INTEGER PRIMARY KEY,
            calories REAL,
            protein REAL,
            carbs REAL,
            fat REAL,
            meals_json TEXT
          )
        ''');
      },
    );
  }

  // -----------------------------
  // PROFILE
  // -----------------------------

  /// Save profile (we store only one row id=1)
  static Future<void> saveProfile({
    required String sex,
    required int age,
    required double heightCm,
    required double weightKg,
    required String activity,
    required String goal,
    required List<String> allergies,
    required List<String> conditions,
  }) async {
    final db = await _database;

    await db.insert(
      'user_profile',
      {
        'id': 1,
        'sex': sex,
        'age': age,
        'height_cm': heightCm,
        'weight_kg': weightKg,
        'activity': activity,
        'goal': goal,
        'allergies': jsonEncode(allergies),
        'conditions': jsonEncode(conditions),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Load profile (null if not saved yet)
  static Future<Map<String, dynamic>?> loadProfile() async {
    final db = await _database;

    final res = await db.query(
      'user_profile',
      where: 'id = ?',
      whereArgs: [1],
      limit: 1,
    );

    if (res.isEmpty) return null;

    final row = res.first;

    return {
      'sex': row['sex'],
      'age': row['age'],
      'height_cm': row['height_cm'],
      'weight_kg': row['weight_kg'],
      'activity': row['activity'],
      'goal': row['goal'],
      'allergies': jsonDecode((row['allergies'] ?? '[]') as String),
      'conditions': jsonDecode((row['conditions'] ?? '[]') as String),
    };
  }

  // -----------------------------
  // LAST RESULT
  // -----------------------------

  /// Save last result (cached result)
  static Future<void> saveLastResult({
    required double calories,
    required double protein,
    required double carbs,
    required double fat,
    required List<Map<String, dynamic>> meals,
  }) async {
    final db = await _database;

    await db.insert(
      'last_result',
      {
        'id': 1,
        'calories': calories,
        'protein': protein,
        'carbs': carbs,
        'fat': fat,
        'meals_json': jsonEncode(meals),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Load last result (null if not saved yet)
  static Future<Map<String, dynamic>?> loadLastResult() async {
    final db = await _database;

    final res = await db.query(
      'last_result',
      where: 'id = ?',
      whereArgs: [1],
      limit: 1,
    );

    if (res.isEmpty) return null;

    final row = res.first;

    return {
      'calories': (row['calories'] as num?)?.toDouble(),
      'protein': (row['protein'] as num?)?.toDouble(),
      'carbs': (row['carbs'] as num?)?.toDouble(),
      'fat': (row['fat'] as num?)?.toDouble(),
      'meals': jsonDecode((row['meals_json'] ?? '[]') as String),
    };
  }
}
