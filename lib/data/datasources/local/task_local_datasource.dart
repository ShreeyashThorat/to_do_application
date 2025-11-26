import '../../../core/services/local_db_service.dart';

class TaskLocalDatasource {
  Future<int> insertTask(Map<String, dynamic> task) async {
    try {
      final db = await LocalDBService.instance.database;
      final rows = await db.insert("todo", task);
      return rows;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> fetchTasks() async {
    try {
      final db = await LocalDBService.instance.database;
      final rows = await db.query(
        "todo"
      );
      return rows;
    } catch (e) {
      rethrow;
    }
  }

  Future<int> updateTask(int id, Map<String, dynamic> task) async {
    try {
      final db = await LocalDBService.instance.database;
      final rows = await db.update(
        "todo",
        task,
        where: "id = ?",
        whereArgs: [id],
      );
      return rows;
    } catch (e) {
      rethrow;
    }
  }

  Future<int> deleteTask(int id) async {
    try {
      final db = await LocalDBService.instance.database;
      final rows = await db.delete("todo", where: "id = ?", whereArgs: [id]);
      return rows;
    } catch (e) {
      rethrow;
    }
  }
}
