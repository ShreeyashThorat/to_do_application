import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/constants/constant_data.dart';
import 'package:to_do_application/core/utils/app_colors.dart';
import 'package:to_do_application/data/models/task_model.dart';
import 'package:to_do_application/features/auth/providers/auth_providers.dart';
import 'package:to_do_application/features/auth/view/login_page.dart';
import 'package:to_do_application/features/auth/widgets/logout_box.dart';
import 'package:to_do_application/features/todo/providers/task_provider.dart';
import 'package:to_do_application/features/todo/view/add_task_page.dart';
import 'package:to_do_application/widgets/custom_textfield.dart';

import '../../../widgets/loading_widgets.dart';
import '../../auth/viewmodel/auth_viewmodel.dart';

class TaskPage extends ConsumerStatefulWidget {
  const TaskPage({super.key});

  @override
  ConsumerState<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends ConsumerState<TaskPage> {
  final TextEditingController taskController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final tasks = ref.watch(taskProvider);

    ref.listen<AuthState>(authProvider, (previous, next) {
      if (next.isLoading && mounted) {
        LoadingWidgets.showLoading(context);
      }
      if (previous?.isLoading == true && next.isLoading == false) {
        if (mounted) Navigator.pop(context);
      }
      if (next.error != null && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error!)));
      }
      if (previous?.user != null && next.user == null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginPage()),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.grey.shade100,
        elevation: 0,
        title: Text(
          "Todo",
          style: TextStyle(
            fontSize: 20,
            color: AppColors.textColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          Consumer(
            builder: (context, ref, child) {
              return PopupMenuButton<String>(
                color: Colors.white,
                elevation: 1,
                popUpAnimationStyle: AnimationStyle(curve: Curves.ease),
                onSelected: (value) async {
                  if (value == "logout") {
                    logoutBox(context);
                  }
                },
                itemBuilder: (BuildContext contesxt) {
                  return [
                    const PopupMenuItem(value: "tags", child: Text("Tags")),
                    const PopupMenuItem(
                      value: "sublist",
                      child: Text("Add List"),
                    ),
                    const PopupMenuItem(
                      value: "logout",
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Logout"),
                          SizedBox(width: 5),
                          Icon(Icons.logout, size: 15),
                        ],
                      ),
                    ),
                  ];
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Consumer(
                  builder: (context, ref, child) {
                    final taskVM = ref.read(taskProvider.notifier);
                    return tasks.when(
                      skipLoadingOnReload: false,
                      skipLoadingOnRefresh: false,
                      data: (data) {
                        if (data.isEmpty) {
                          return Center(
                            child: Text(
                              "Data not found",
                              style: TextStyle(color: Colors.black),
                            ),
                          );
                        } else {
                          return ListView.separated(
                            itemCount: data.length,
                            itemBuilder: (context, index) {
                              return Dismissible(
                                key: UniqueKey(),
                                onDismissed: (direction) {
                                  try {
                                    taskVM.deleteTask(data[index].id!);
                                  } catch (e) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Something went wrong"),
                                      ),
                                    );
                                  }
                                },
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (_) =>
                                                AddTaskPage(task: data[index]),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color:
                                          data[index].highlight == 0
                                              ? Colors.white
                                              : AppColors.primaryColor
                                                  .withValues(alpha: 0.2),
                                      border: Border(
                                        left: BorderSide(
                                          width: 5,
                                          color:
                                              data[index].priority == 0
                                                  ? AppColors.primaryColor
                                                  : ConstantData.priorityList
                                                      .firstWhere(
                                                        (e) =>
                                                            e.priority ==
                                                            data[index]
                                                                .priority,
                                                      )
                                                      .color,
                                        ),
                                      ),
                                    ),
                                    padding: EdgeInsets.only(
                                      left: size.width * 0.02,
                                      top: 10,
                                      bottom: 10,
                                      right: size.width * 0.05,
                                    ),
                                    child: Row(
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            try {
                                              final updatedTask = data[index]
                                                  .copyWith(
                                                    status:
                                                        data[index].status ==
                                                                "complete"
                                                            ? "pending"
                                                            : "complete",
                                                    updatedAt:
                                                        DateTime.now()
                                                            .toIso8601String(),
                                                  );
                                              taskVM.updateTask(
                                                data[index].id!,
                                                updatedTask,
                                              );
                                            } catch (e) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "Something went wrong",
                                                  ),
                                                ),
                                              );
                                            }
                                          },
                                          icon:
                                              data[index].status != "complete"
                                                  ? Icon(
                                                    Icons.circle_outlined,
                                                    size: 22,
                                                  )
                                                  : Icon(
                                                    Icons.check_circle_rounded,
                                                    size: 22,
                                                    color: Colors.amber,
                                                  ),
                                        ),
                                        Text(
                                          data[index].taskName!,
                                          style: TextStyle(
                                            decoration:
                                                data[index].status == "complete"
                                                    ? TextDecoration.lineThrough
                                                    : null,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                data[index].status == "complete"
                                                    ? Colors.grey
                                                    : AppColors.textColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return Divider(
                                thickness: 1,
                                height: 1,
                                color: Colors.grey.shade100,
                              );
                            },
                          );
                        }
                      },
                      error:
                          (err, stack) =>
                              Center(child: Text("Something went wrong")),
                      loading: () => Center(child: CircularProgressIndicator()),
                    );
                  },
                ),
                Positioned(
                  bottom: 15,
                  right: 15,
                  child: FloatingActionButton(
                    elevation: 1,
                    backgroundColor: AppColors.accentColor,
                    foregroundColor: Colors.white,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AddTaskPage()),
                      );
                    },
                    child: Icon(Icons.add_rounded),
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(width: 1, color: Colors.grey.shade200),
              ),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.05,
              vertical: 12,
            ),
            child: Row(
              children: [
                Expanded(
                  child: CustomTextFormField(
                    radius: 12,
                    controller: taskController,
                    hintText: "Quick add task",
                    verticalPadding: 10,
                    maxLines: 3,
                  ),
                ),
                Consumer(
                  builder: (context, ref, child) {
                    final taskVM = ref.read(taskProvider.notifier);
                    return IconButton(
                      onPressed: () {
                        if (taskController.text.trim().isNotEmpty) {
                          try {
                            taskVM
                                .addTask(
                                  TaskModel(
                                    taskName: taskController.text.trim(),
                                    createdAt: DateTime.now().toIso8601String(),
                                    updatedAt: DateTime.now().toIso8601String(),
                                  ),
                                )
                                .then(
                                  (_) =>
                                      setState(() => taskController.text = ""),
                                );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Something went wrong")),
                            );
                          }
                        }
                      },
                      icon: Icon(
                        Icons.send_rounded,
                        color: AppColors.textColor,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
