import 'package:sqflite/sqflite.dart';
import 'package:tpa/core/services/database_service.dart';


class DashboardService {
  /// Total users (tourists + admin)
  static Future<int> getUsersCount() async {
    final db = await DatabaseService.database;
    final result = await db.rawQuery("SELECT COUNT(*) as count FROM users");
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Total destinations
  static Future<int> getDestinationsCount() async {
    final db = await DatabaseService.database;
    final result =
        await db.rawQuery("SELECT COUNT(*) as count FROM destinations");
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Destinations with VR images
  static Future<int> getVrEnabledCount() async {
    final db = await DatabaseService.database;
    final result = await db.rawQuery(
      "SELECT COUNT(*) as count FROM destinations WHERE vrImagePath IS NOT NULL AND vrImagePath != ''",
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Destinations with video
  static Future<int> getVideoCount() async {
    final db = await DatabaseService.database;
    final result = await db.rawQuery(
      "SELECT COUNT(*) as count FROM destinations WHERE videoPath IS NOT NULL AND videoPath != ''",
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }
}