import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:to_do_application/data/models/task_model.dart';

class AddTaskState {
  final TextEditingController titleController;
  final TextEditingController notesController;

  final int? tags;
  final String? dueDate;
  final int priority;
  final int highlight;
  final TaskModel? existingTask;

  AddTaskState({
    required this.titleController,
    required this.notesController,
    this.tags,
    this.dueDate,
    this.priority = 0,
    this.highlight = 0,
    this.existingTask,
  });

  AddTaskState copyWith({
    TextEditingController? titleController,
    TextEditingController? notesController,
    int? tags,
    String? dueDate,
    int? priority,
    int? highlight,
    TaskModel? existingTask,
  }) {
    return AddTaskState(
      titleController: titleController ?? this.titleController,
      notesController: notesController ?? this.notesController,
      tags: tags ?? this.tags,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      highlight: highlight ?? this.highlight,
      existingTask: existingTask ?? this.existingTask,
    );
  }
}

class AddTaskNotifier extends StateNotifier<AddTaskState> {
  AddTaskNotifier()
    : super(
        AddTaskState(
          titleController: TextEditingController(),
          notesController: TextEditingController(),
        ),
      );

  @override
  void dispose() {
    state.titleController.dispose();
    state.notesController.dispose();
    super.dispose();
  }

  void loadExistingTask(TaskModel task) {
    state.titleController.text = task.taskName ?? "";
    state.notesController.text = task.notes ?? "";

    state = state.copyWith(
      existingTask: task,
      tags: task.tag,
      dueDate: task.dueDate,
      priority: task.priority ?? 0,
      highlight: task.highlight ?? 0,
    );
  }

  void updateTag(int? tag) {
    state = state.copyWith(tags: tag);
  }

  void updatePriority(int p) {
    state = state.copyWith(priority: p);
  }

  void toggleHighlight() {
    state = state.copyWith(highlight: state.highlight == 1 ? 0 : 1);
  }

  void updateDueDate(String? date) {
    state = state.copyWith(dueDate: date);
  }

  TaskModel buildTask() {
    final t = state.existingTask;

    return TaskModel(
      id: t?.id,
      taskName: state.titleController.text.trim(),
      notes: state.notesController.text.trim(),
      tag: state.tags,
      dueDate: state.dueDate,
      reminderDate: t?.reminderDate,
      priority: state.priority,
      highlight: state.highlight,
      status: t?.status ?? "pending",
      createdAt: t?.createdAt,
      updatedAt: DateTime.now().toString(),
    );
  }
}
