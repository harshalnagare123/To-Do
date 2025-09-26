import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task.dart';

class DBHelper {
  static Database? _db;
  static final int _version = 1;
  static final String _tableName = "tasks";

  static Future<void> initDb() async {
    if (_db != null) {
      return;
    }
    try {
      String _path = await getDatabasesPath();
      String path = join(_path, 'tasks.db');
      _db = await openDatabase(
        path,
        version: _version,
        onCreate: (db, version) {
          return db.execute(
            "CREATE TABLE $_tableName("
                "id INTEGER PRIMARY KEY AUTOINCREMENT, "
                "title TEXT, "
                "note TEXT, "
                "isCompleted INTEGER, " // store as INTEGER (1 for true, 0 for false)
                "date TEXT, "
                "startTime TEXT, "
                "endTime TEXT, "
                "color INTEGER, "
                "remind INTEGER, "
                "repeat TEXT)",
          );
        },
      );
    } catch (e) {
      print("Error initializing database: $e");
    }
  }

  static Future<int> insertTask(Task task) async {
    try {
      int id = await _db!.insert(_tableName, task.toJson());
      return id;
    } catch (e) {
      print("Error inserting task: $e");
      return -1;
    }
  }

  static Future<List<Task>> getTasks() async {
    try {
      List<Map<String, dynamic>> tasks = await _db!.query(_tableName);
      return tasks.map((data) => Task.fromJson(data)).toList();
    } catch (e) {
      print("Error querying tasks: $e");
      return [];
    }
  }

  static Future<int> deleteTask(int id) async {
    try {
      int count = await _db!.delete(
        _tableName,
        where: 'id = ?',
        whereArgs: [id],
      );
      return count;
    } catch (e) {
      print("Error deleting task: $e");
      return -1;
    }
  }

  static Future<int> updateTask(Task task) async {
    try {
      int count = await _db!.update(
        _tableName,
        task.toJson(),
        where: 'id = ?',
        whereArgs: [task.id],
      );
      return count;
    } catch (e) {
      print("Error updating task: $e");
      return -1;
    }
  }
}
