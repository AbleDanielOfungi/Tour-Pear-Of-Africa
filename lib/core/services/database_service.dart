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
          role TEXT,
          phone TEXT
        )
        ''');

        await db.execute('''
        CREATE TABLE liked_destinations(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  userId INTEGER,
  destinationId INTEGER
)''');


        await db.execute('''
CREATE TABLE agencies(
id INTEGER PRIMARY KEY AUTOINCREMENT,
name TEXT,
location TEXT,
description TEXT,
services TEXT,
imagePath TEXT,
phone TEXT,
whatsapp TEXT,
website TEXT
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

        await db.execute('''
CREATE TABLE hotels(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT,
  location TEXT,
  description TEXT,
  imagePath TEXT,
  phone TEXT,
  whatsapp TEXT,
  priceRange TEXT,
  category TEXT
)
''');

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
