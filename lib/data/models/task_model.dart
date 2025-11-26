class TaskModel {
  int? id;
  String? taskName;
  String? notes;
  int? tag;
  String? dueDate;
  String? reminderDate;
  int? priority;
  int? highlight;
  String? status;
  String? createdAt;
  String? updatedAt;

  TaskModel({
    this.id,
    this.taskName,
    this.notes,
    this.tag,
    this.dueDate,
    this.reminderDate,
    this.priority,
    this.highlight,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  TaskModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    taskName = json['task_name'] ?? "";
    notes = json['notes'] ?? "";
    tag = json['tag'] ?? 0;
    dueDate = json['due_date'] ?? "";
    reminderDate = json['reminder_date'] ?? "";
    priority = json['priority'] ?? 0;
    highlight = json['highlight'] ?? 0;
    status = json['status'] ?? "pending";
    createdAt = json['created_at'] ?? "";
    updatedAt = json['updated_at'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['task_name'] = taskName;
    data['notes'] = notes;
    data['tag'] = tag;
    data['due_date'] = dueDate;
    data['reminder_date'] = reminderDate;
    data['priority'] = priority;
    data['highlight'] = highlight;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  TaskModel copyWith({
    int? id,
    String? taskName,
    String? notes,
    int? tag,
    String? dueDate,
    String? reminderDate,
    int? priority,
    int? highlight,
    String? status,
    String? createdAt,
    String? updatedAt,
  }) {
    return TaskModel(
      id: id ?? this.id,
      taskName: taskName ?? this.taskName,
      notes: notes ?? this.notes,
      tag: tag ?? this.tag,
      dueDate: dueDate ?? this.dueDate,
      reminderDate: reminderDate ?? this.reminderDate,
      priority: priority ?? this.priority,
      highlight: highlight ?? this.highlight,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
