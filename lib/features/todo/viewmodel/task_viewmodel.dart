import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:to_do_application/data/models/task_model.dart';
import 'package:to_do_application/data/repositories/task_repository.dart';

class TaskViewModel extends StateNotifier<AsyncValue<List<TaskModel>>> {
  final TaskRepository repository;

  int selectedTaskId = 0;

  TaskViewModel(this.repository) : super(const AsyncLoading()) {
    getAllTasks();
  }

  Future<void> getAllTasks() async {
    try {
      state = AsyncValue.loading();

      state = await AsyncValue.guard(() async {
        final tasks = await repository.getAllTasks();
        return tasks;
      });
    } catch (e) {
      throw "Something went wrong";
    }
  }

  Future<void> addTask(TaskModel task) async {
    try {
      await repository.addTask(task);
      await getAllTasks();
    } catch (e) {
      throw "Something went wrong";
    }
  }

  Future<void> updateTask(int id, TaskModel task) async {
    try {
      await repository.updateTask(id, task);
      await getAllTasks();
    } catch (e) {
      throw "Something went wrong";
    }
  }

  Future<void> deleteTask(int id) async {
    try {
      await repository.deleteTask(id);
      await getAllTasks();
    } catch (e) {
      throw "Something went wrong";
    }
  }
}
