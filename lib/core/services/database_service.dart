import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'tourism_vr.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE users(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          email TEXT UNIQUE,
          password TEXT,
          role TEXT 
        )
        ''');

        await db.execute('''
CREATE TABLE destinations(
id INTEGER PRIMARY KEY AUTOINCREMENT,
name TEXT,
location TEXT,
description TEXT,
category TEXT,
imagePath TEXT,
vrImagePath TEXT,
videoPath TEXT,
vrVideoPath TEXT,
audioGuidePath TEXT,
latitude REAL,
longitude REAL
)''');

        // default admin
        await db.insert("users", {
          "name": "Administrator",
          "email": "admin@tourism.com",
          "password": "admin123",
          "role": "admin",
        });
      },
    );

    return _database!;
  }
}
