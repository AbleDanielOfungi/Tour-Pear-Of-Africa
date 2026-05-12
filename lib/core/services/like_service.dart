import 'package:sqflite/sqflite.dart';
import 'package:tpa/core/services/database_service.dart';
// import '../database/database_service.dart';

class LikeService {
  /// LIKE
  static Future<void> like(int userId, int destinationId) async {
    final db = await DatabaseService.database;

    await db.insert('liked_destinations', {
      'userId': userId,
      'destinationId': destinationId,
    });
  }

  /// UNLIKE
  static Future<void> unlike(int userId, int destinationId) async {
    final db = await DatabaseService.database;

    await db.delete(
      'liked_destinations',
      where: 'userId = ? AND destinationId = ?',
      whereArgs: [userId, destinationId],
    );
  }

  /// CHECK IF LIKED
  static Future<bool> isLiked(int userId, int destinationId) async {
    final db = await DatabaseService.database;

    final result = await db.query(
      'liked_destinations',
      where: 'userId = ? AND destinationId = ?',
      whereArgs: [userId, destinationId],
    );

    return result.isNotEmpty;
  }

  /// GET LIKED DESTINATIONS IDS
  static Future<List<int>> getLikedIds(int userId) async {
    final db = await DatabaseService.database;

    final result = await db.query(
      'liked_destinations',
      where: 'userId = ?',
      whereArgs: [userId],
    );

    return result.map((e) => e['destinationId'] as int).toList();
  }
}
