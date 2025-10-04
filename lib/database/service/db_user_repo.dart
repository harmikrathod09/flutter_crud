import 'package:crud/database/model/db_model.dart';
import 'package:crud/database/service/db_user_service.dart';
import 'package:sqflite/sqflite.dart';

class DbUserRepo extends DbUserService {

  // Insert a user
  Future<int> insertUser(DbUserModel user) async {
    final Database db = await initDatabase();
    return await db.insert("users", user.toMap());
  }

  // Fetch all users
  Future<List<DbUserModel>> getUsers() async {
    final Database db = await initDatabase();
    final List<Map<String, dynamic>> maps = await db.query("users");
    return maps.map((e) => DbUserModel.fromMap(e)).toList();
  }

  // Update a user
  Future<int> updateUser(DbUserModel user) async {
    final Database db = await initDatabase();
    return await db.update(
      "users",
      user.toMap(),
      where: "uid = ?",
      whereArgs: [user.id],
    );
  }

  // Delete a user
  Future<int> deleteUser(int id) async {
    final Database db = await initDatabase();
    return await db.delete(
      "users",
      where: "uid = ?",
      whereArgs: [id],
    );
  }
}
