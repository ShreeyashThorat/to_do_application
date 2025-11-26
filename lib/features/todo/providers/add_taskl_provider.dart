import 'package:flutter_riverpod/legacy.dart';

import '../viewmodel/add_task_viewmodel.dart';

final addTaskProvider =
    StateNotifierProvider.autoDispose<AddTaskNotifier, AddTaskState>((ref) {
      return AddTaskNotifier();
    });
