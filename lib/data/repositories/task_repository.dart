import 'package:to_do_application/data/datasources/local/task_local_datasource.dart';
import 'package:to_do_application/data/models/task_model.dart';

class TaskRepository {
  final TaskLocalDatasource datasource;

  TaskRepository(this.datasource);

  Future<int> addTask(TaskModel task) async {
    try {
      return datasource.insertTask(task.toJson());
    } catch (e) {
      throw "Failed to add task";
    }
  }

  Future<List<TaskModel>> getAllTasks() async {
    try {
      final data = await datasource.fetchTasks();
      return data.map((e) => TaskModel.fromJson(e)).toList();
    } catch (e) {
      throw "Failed to get tasks";
    }
  }

  Future<int> updateTask(int id, TaskModel task) async {
    try {
      return datasource.updateTask(id, task.toJson());
    } catch (e) {
      throw "Failed to update tasks";
    }
  }

  Future<int> deleteTask(int id) async {
    try {
      return datasource.deleteTask(id);
    } catch (e) {
      throw "Failed to delete tasks";
    }
  }
}
