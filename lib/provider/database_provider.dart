import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class DatabaseProvider {
  DatabaseProvider._internal();
  static final DatabaseProvider _instance = DatabaseProvider._internal();
  factory DatabaseProvider() => _instance;

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = p.join(await getDatabasesPath(), 'bookloop.db');
    return await openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE BookItem (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        review TEXT NOT NULL,
        imagePath TEXT NOT NULL,
        price INTEGER NOT NULL DEFAULT 0,
        status TEXT NOT NULL DEFAULT 'tersedia',
        sellerName TEXT NOT NULL DEFAULT '',
        sellerPhone TEXT NOT NULL DEFAULT '',
        latitude REAL NOT NULL,
        longitude REAL NOT NULL
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute(
          "ALTER TABLE BookItem ADD COLUMN price INTEGER NOT NULL DEFAULT 0");
      await db.execute(
          "ALTER TABLE BookItem ADD COLUMN status TEXT NOT NULL DEFAULT 'tersedia'");
    }
    if (oldVersion < 3) {
      await db.execute(
          "ALTER TABLE BookItem ADD COLUMN sellerName TEXT NOT NULL DEFAULT ''");
      await db.execute(
          "ALTER TABLE BookItem ADD COLUMN sellerPhone TEXT NOT NULL DEFAULT ''");
    }
  }
}
