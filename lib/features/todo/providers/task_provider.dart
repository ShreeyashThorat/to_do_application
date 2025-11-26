import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:to_do_application/data/repositories/task_repository.dart';
import 'package:to_do_application/features/todo/viewmodel/task_viewmodel.dart';

import '../../../data/datasources/local/task_local_datasource.dart';
import '../../../data/models/task_model.dart';

// TaskRepository provider
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final datasource = ref.read(taskLocalDatasourceProvider);
  return TaskRepository(datasource);
});

// Task Local Datasource provider
final taskLocalDatasourceProvider = Provider<TaskLocalDatasource>((ref) {
  return TaskLocalDatasource();
});

// Task StateNotifier provider
final taskProvider =
    StateNotifierProvider<TaskViewModel, AsyncValue<List<TaskModel>>>((ref) {
      final repository = ref.watch(taskRepositoryProvider);
      return TaskViewModel(repository);
    });
