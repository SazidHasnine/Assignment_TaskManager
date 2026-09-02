import 'dart:convert';

import 'package:assignment_taskmanager/models/task_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class TaskProvider extends ChangeNotifier{
  List<TaskModel> _tasks = [];
  final _uuid = const Uuid();

  List<TaskModel> get tasks => _tasks;
  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((t) => t.isCompleted).length;
  int get pendingTasks => _tasks.where((t) => !t.isCompleted).length;
  double get progress => _tasks.length > 0 ? completedTasks / totalTasks : 0.0;

  TaskProvider() {
    loadTasks();
  }

  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_tasks.map((t) => t.toJson()).toList());
    await prefs.setString('tasks', encoded);
  }

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? taskString = prefs.getString('tasks');

    if(taskString != null) {
      final List<dynamic> decoded = jsonDecode(taskString);
      _tasks = decoded.map((item) => TaskModel.fromJson(item)).toList();
      notifyListeners();
    }
  }

  void addTasks(String taskTitle, String taskDesc){
    final newTask = TaskModel(
        id: _uuid.v4(),
        title: taskTitle,
        description: taskDesc,
        isCompleted: false
    );

    _tasks.add(newTask);
    saveTasks();
    notifyListeners();
  }

  void toggleTaskStatus(String id) {
    final taskIndex = _tasks.indexWhere((t) => t.id == id);

    if(taskIndex != -1) {
      _tasks[taskIndex].isCompleted = !_tasks[taskIndex].isCompleted;
      saveTasks();
      notifyListeners();
    }
  }

  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    saveTasks();
    notifyListeners();
  }
}