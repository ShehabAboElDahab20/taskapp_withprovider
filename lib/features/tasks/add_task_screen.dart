import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tasky/core/services/preferences_manager.dart';
import 'package:tasky/core/widgets/custom_text_form_field.dart';
import 'package:tasky/features/tasks/tasks_controller.dart';
import 'package:tasky/models/task_model.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TasksController>(
      create: (_) => TasksController(),
      builder: (context, _) {
        final tasksController = context.read<TasksController>();
        return Scaffold(
          appBar: AppBar(title: Text('New Task')),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Form(
                key: _key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextFormField(
                      controller: tasksController.taskNameController,
                      title: "Task Name",
                      hintText: 'Finish UI design for login screen',
                      validator: (String? value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Please Enter Task Name";
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    CustomTextFormField(
                      title: "Task Description",
                      controller: tasksController.taskDescriptionController,
                      maxLines: 5,
                      hintText:
                          'Finish onboarding UI and hand off to devs by Thursday.',
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'High Priority',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Switch(
                          value: tasksController.isHighPriority,
                          onChanged: (bool value) {
                            tasksController.isHighPriority = value;
                          },
                        ),
                      ],
                    ),
                    Spacer(),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(MediaQuery.of(context).size.width, 40),
                      ),
                      onPressed: () async {
                        context.read<TasksController>().addTask(
                            tasksController.taskNameController.text,
                            tasksController.taskDescriptionController.text,
                            tasksController.isHighPriority);
                        Navigator.of(context).pop(true);
                      },
                      label: Text('Add Task'),
                      icon: Icon(Icons.add),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
