import 'package:sqflite/sqflite.dart';
import 'package:tpa/core/services/database_service.dart';
import 'package:tpa/features/authentication/data/models/hotel_model.dart';


class HotelService {

  Future<void> addHotel(HotelModel hotel) async {
    final db = await DatabaseService.database;
    await db.insert("hotels", hotel.toMap());
  }

  Future<List<HotelModel>> getHotels() async {
    final db = await DatabaseService.database;
    final data = await db.query("hotels");

    return data.map((e) => HotelModel.fromMap(e)).toList();
  }

  Future<void> deleteHotel(int id) async {
    final db = await DatabaseService.database;
    await db.delete("hotels", where: "id = ?", whereArgs: [id]);
  }

  Future<void> updateHotel(HotelModel hotel) async {
    final db = await DatabaseService.database;
    await db.update(
      "hotels",
      hotel.toMap(),
      where: "id = ?",
      whereArgs: [hotel.id],
    );
  }
}