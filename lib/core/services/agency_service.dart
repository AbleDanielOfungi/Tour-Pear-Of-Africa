import 'package:sqflite/sqflite.dart';

import 'package:tpa/core/services/database_service.dart';

import 'package:tpa/features/authentication/data/models/agency_model.dart';

class AgencyService {
  /// =========================
  /// GET ALL
  /// =========================
  Future<List<AgencyModel>> getAgencies() async {
    final db = await DatabaseService.database;

    final data = await db.query("agencies", orderBy: "id DESC");

    return data.map((e) => AgencyModel.fromMap(e)).toList();
  }

  /// =========================
  /// ADD
  /// =========================
  Future<void> addAgency(AgencyModel agency) async {
    final db = await DatabaseService.database;

    await db.insert(
      "agencies",
      agency.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// =========================
  /// UPDATE
  /// =========================
  Future<void> updateAgency(AgencyModel agency) async {
    final db = await DatabaseService.database;

    await db.update(
      "agencies",
      agency.toMap(),
      where: "id = ?",
      whereArgs: [agency.id],
    );
  }

  /// =========================
  /// DELETE
  /// =========================
  Future<void> deleteAgency(int id) async {
    final db = await DatabaseService.database;

    await db.delete(
      "agencies",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}