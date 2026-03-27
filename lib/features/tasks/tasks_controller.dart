import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tasky/core/constant/storage_key.dart';
import 'package:tasky/core/services/preferences_manager.dart';
import 'package:tasky/models/task_model.dart';

class TasksController extends ChangeNotifier {
  List<TaskModel> tasks = [];
  TextEditingController taskNameController = TextEditingController();
  TextEditingController taskDescriptionController = TextEditingController();
  bool isHighPriority = true;

  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  Future<void> addTask(
      String taskName, String taskDescription, bool isHighPriority) async {
    if (_key.currentState?.validate() ?? false) {
      final taskJson = PreferencesManager().getString(StorageKey.tasks);

      List<dynamic> listTasks = [];

      if (taskJson != null) {
        listTasks = jsonDecode(taskJson);
      }

      // listTasks.length = 1 -> 1 + 1
      TaskModel model = TaskModel(
        id: listTasks.length + 1,
        taskName: taskNameController.text,
        taskDescription: taskDescriptionController.text,
        isHighPriority: isHighPriority,
      );

      listTasks.add(model.toJson());

      final taskEncode = jsonEncode(listTasks);
      await PreferencesManager().setString(StorageKey.tasks, taskEncode);
      notifyListeners();
    }
  }

  void toogleHighPriority() {
    isHighPriority = !isHighPriority;
    notifyListeners();
  }
}
