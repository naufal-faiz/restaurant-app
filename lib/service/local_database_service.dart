import 'package:seru_food/data/model/restaurant.dart';
import 'package:sqflite/sqflite.dart';

class LocalDatabaseService {
  static const String _dbName = 'seru_food.db';
  static const String _tableName = 'favorite_restaurant';
  static const int version = 1;

  Future<void> createTables(Database db) async {
    await db.execute("""
    CREATE TABLE $_tableName (
      id TEXT PRIMARY KEY,
      name TEXT,
      description TEXT,
      pictureId TEXT,
      city TEXT,
      rating REAL
    )
  """);
  }

  Future<Database> initializeDB() async {
    return openDatabase(
      _dbName,
      version: version,
      onCreate: (Database db, int version) async {
        await createTables(db);
      },
    );
  }

  Future<String> insertItem(Restaurant restaurant) async {
    final db = await initializeDB();

    final data = restaurant.toJson();
    final id = await db.insert(
      _tableName,
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return id.toString();
  }

  Future<List<Restaurant>> getAllItems() async {
    final db = await initializeDB();
    final result = await db.query(_tableName);
    return result.map((result) => Restaurant.fromJson(result)).toList();
  }

  Future<Restaurant?> getItemById(String id) async {
    final db = await initializeDB();
    final result = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (result.isNotEmpty) {
      return Restaurant.fromJson(result.first);
    }
    return null;
  }

  Future<void> deleteItem(String id) async {
    final db = await initializeDB();
    await db.delete(_tableName, where: 'id = ?', whereArgs: [id]);
  }
}
