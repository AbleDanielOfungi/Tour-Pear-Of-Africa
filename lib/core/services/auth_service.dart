import 'package:sqflite/sqflite.dart';
import 'package:tpa/features/authentication/data/models/user_model.dart';

import 'database_service.dart';

class AuthService {
  Future<int> register(UserModel user) async {
    final db = await DatabaseService.database;

    return await db.insert(
      "users",
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<UserModel?> login(String email, String password) async {
    final db = await DatabaseService.database;

    final result = await db.query(
      "users",
      where: "email = ? AND password = ?",
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      return UserModel.fromMap(result.first);
    }

    return null;
  }

  Future<void> updateUser(UserModel user) async {
    final db = await DatabaseService.database;

    await db.update(
      "users",
      user.toMap(),
      where: "id = ?",
      whereArgs: [user.id],
    );
  }

  Future<List<UserModel>> getTourists() async {
    final db = await DatabaseService.database;

    final result = await db.query(
      "users",
      where: "role = ?",
      whereArgs: ["tourist"],
    );

    // Debug print
    print("Found ${result.length} tourists in DB"); // <--- add this to check

    return result.map((e) => UserModel.fromMap(e)).toList();
  }

  Future<void> deleteUser(int id) async {
    final db = await DatabaseService.database;

    await db.delete("users", where: "id = ?", whereArgs: [id]);
  }
}
