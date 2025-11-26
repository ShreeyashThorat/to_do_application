import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDBService {
  LocalDBService._();

  static final LocalDBService instance = LocalDBService._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    const dbName = "todo_app.db";

    final path = join(dbPath, dbName);

    return await openDatabase(
      path,
      version: 3,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute("PRAGMA foreign_keys = ON");
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE todo (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        task_name TEXT NOT NULL,
        notes TEXT DEFAULT NULL,
        tag int INTEGER DEFAULT NULL,
        due_date TEXT DEFAULT NULL,
        reminder_date TEXT DEFAULT NULL,
        priority INTEGER DEFAULT 0,
        highlight INTEGER DEFAULT 0,
        status TEXT DEFAULT 'pending',
        created_at TEXT,
        updated_at TEXT
      )
    ''');
  }
}
