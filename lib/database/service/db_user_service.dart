import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbUserService {
  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), "users.db");
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            uid INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            mobile TEXT
          )
        ''');
      },
    );
  }
}
