import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:to_do_application/core/constants/constant_data.dart';
import 'package:to_do_application/core/utils/app_colors.dart';
import 'package:to_do_application/data/models/task_model.dart';
import 'package:to_do_application/widgets/custom_textfield.dart';

import '../../../widgets/custom_elevated_btn.dart';
import '../providers/add_taskl_provider.dart';
import '../providers/task_provider.dart';

class AddTaskPage extends ConsumerStatefulWidget {
  final TaskModel? task;
  const AddTaskPage({super.key, this.task});

  @override
  ConsumerState<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends ConsumerState<AddTaskPage> {
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    if (widget.task != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        log(widget.task!.toJson().toString());
        ref.read(addTaskProvider.notifier).loadExistingTask(widget.task!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final state = ref.watch(addTaskProvider);
    final notifier = ref.read(addTaskProvider.notifier);

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.grey.shade100),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.05,
                  vertical: 15,
                ),
                children: [
                  CustomTextFormField(
                    controller: state.titleController,
                    hintText: "Task name",
                  ),
                  SizedBox(height: 10),
                  CustomTextFormField(
                    controller: state.notesController,
                    hintText: "Notes",
                    maxLines: 5,
                  ),
                  SizedBox(height: 10),
                  Divider(thickness: 1, color: Colors.grey.shade200),
                  Text(
                    "Tags",
                    style: TextStyle(fontSize: 16, color: AppColors.textColor),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                    height: 30,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: AlwaysScrollableScrollPhysics(),
                      itemCount: ConstantData.tags.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            if (state.tags == ConstantData.tags[index].id) {
                              notifier.updateTag(-1);
                            } else {
                              notifier.updateTag(ConstantData.tags[index].id);
                            }
                          },
                          child: Container(
                            alignment: Alignment.center,
                            margin: EdgeInsets.symmetric(horizontal: 5),
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: ConstantData.tags[index].color,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                state.tags == ConstantData.tags[index].id
                                    ? Padding(
                                      padding: const EdgeInsets.only(right: 5),
                                      child: Icon(
                                        size: 16,
                                        Icons.check_rounded,
                                        color: Colors.white,
                                      ),
                                    )
                                    : Container(),
                                Text(
                                  ConstantData.tags[index].tagName,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(thickness: 1, color: Colors.grey.shade200),
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () async {
                      if (state.dueDate != null &&
                          state.dueDate!.trim().isNotEmpty) {
                        notifier.updateDueDate("");
                      } else {
                        final now = DateTime.now();

                        DateTime? selectedDate = await showDatePicker(
                          context: context,
                          initialDate: now,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2100),
                        );

                        if (selectedDate == null) return;

                        TimeOfDay? selectedTime = await showTimePicker(
                          // ignore: use_build_context_synchronously
                          context: context,
                          initialTime: TimeOfDay(
                            hour: now.hour,
                            minute: now.minute,
                          ),
                        );

                        selectedTime ??= const TimeOfDay(hour: 9, minute: 0);

                        final finalDateTime = DateTime(
                          selectedDate.year,
                          selectedDate.month,
                          selectedDate.day,
                          selectedTime.hour,
                          selectedTime.minute,
                        );

                        notifier.updateDueDate(finalDateTime.toString());
                      }
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Due Date",
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          state.dueDate != null && state.dueDate != ""
                              ? state.dueDate!
                              : "No due date set",
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(thickness: 1, color: Colors.grey.shade200),
                  SizedBox(height: 10),
                  RichText(
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                          text: "Priority ",
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColors.textColor,
                          ),
                        ),
                        TextSpan(
                          text:
                              ConstantData.priorityList
                                  .firstWhere(
                                    (i) => i.priority == state.priority,
                                  )
                                  .title,
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                    height: 30,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: AlwaysScrollableScrollPhysics(),
                      itemCount: ConstantData.priorityList.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            notifier.updatePriority(
                              ConstantData.priorityList[index].priority,
                            );
                          },
                          child: Container(
                            alignment: Alignment.center,
                            margin: EdgeInsets.symmetric(horizontal: 5),
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 5,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                state.priority ==
                                        ConstantData
                                            .priorityList[index]
                                            .priority
                                    ? Icon(
                                      size: 18,
                                      Icons.stop_circle_outlined,
                                      color: Colors.amber,
                                    )
                                    : Icon(
                                      size: 18,
                                      Icons.circle_outlined,
                                      color: Colors.grey,
                                    ),
                                Icon(
                                  Icons.flag_rounded,
                                  color: ConstantData.priorityList[index].color,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(thickness: 1, color: Colors.grey.shade200),
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () {
                      notifier.toggleHighlight();
                    },
                    child: Row(
                      children: [
                        Icon(
                          state.highlight == 0
                              ? Icons.star_border_rounded
                              : Icons.star_rounded,
                          color:
                              state.highlight == 0 ? Colors.grey : Colors.amber,
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Highlight",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.textColor,
                              ),
                            ),
                            Text(
                              "Make this task stand out in the list",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Divider(thickness: 1, color: Colors.grey.shade200),
                ],
              ),
            ),
            Consumer(
              builder: (context, ref, child) {
                return Container(
                  width: size.width,
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width * 0.05,
                    vertical: 10,
                  ),
                  child: CustomElevatedButton(
                    elevation: 0,
                    onPress: () {
                      if (formKey.currentState!.validate()) {
                        try {
                          final task = notifier.buildTask();
                          final taskVM = ref.read(taskProvider.notifier);
                          if (widget.task == null) {
                            taskVM.addTask(task);
                          } else {
                            taskVM.updateTask(task.id!, task);
                          }
                          Navigator.pop(context);
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Something went wrong")),
                          );
                        }
                      }
                    },
                    buttonContent: Text(
                      widget.task == null ? "Add Task" : "Update Task",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
