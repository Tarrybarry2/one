import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDB {
  static final AppDB _i = AppDB._internal();
  factory AppDB() => _i;
  AppDB._internal();

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'routine_app.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (Database d, int v) async {
        await d.execute('''
          CREATE TABLE categories(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL UNIQUE,
            color TEXT,
            icon TEXT
          );
        ''');

        // seed defaults
        await d.insert('categories', {'name': 'Work', 'color': '#FF5B79AC', 'icon': '💼'});
        await d.insert('categories', {'name': 'Study', 'color': '#FF6A11CB', 'icon': '📚'});
        await d.insert('categories', {'name': 'Health', 'color': '#FF22C1C3', 'icon': '💪'});
        await d.insert('categories', {'name': 'Personal', 'color': '#FFFF8C00', 'icon': '🌟'});

        await d.execute('''
          CREATE TABLE routines(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            time INTEGER NOT NULL,
            category_id INTEGER,
            user_id TEXT,
            created_at INTEGER NOT NULL,
            FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE SET NULL
          );
        ''');
      },
    );
  }
}
