import 'package:sqflite/sqflite.dart';
import 'package:tpa/core/services/database_service.dart';
import 'package:tpa/features/authentication/data/models/destination_model.dart';

class DestinationService {
  Future<int> addDestination(DestinationModel destination) async {
    final db = await DatabaseService.database;

    return await db.insert(
      "destinations",
      destination.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<DestinationModel>> getDestinations() async {
    final db = await DatabaseService.database;

    final List<Map<String, dynamic>> maps = await db.query("destinations");

    return List.generate(maps.length, (i) {
      return DestinationModel.fromMap(maps[i]);
    });
  }

  Future<void> deleteDestination(int id) async {
    final db = await DatabaseService.database;

    await db.delete("destinations", where: "id = ?", whereArgs: [id]);
  }
}
