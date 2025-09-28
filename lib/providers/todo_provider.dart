import 'package:flutter/material.dart';
import '../models/todo.dart';
import 'dart:math';

class TodoProvider with ChangeNotifier {
  final List<Todo> _tasks = [];
  String _filter = 'All';

  String get filter => _filter;

  List<Todo> get filteredTasks {
    if (_filter == 'Active') {
      return _tasks.where((task) => !task.isDone).toList();
    } else if (_filter == 'Done') {
      return _tasks.where((task) => task.isDone).toList();
    }
    return _tasks;
  }

  void addTask(String title) {
    final newTodo = Todo(
      id: Random().nextDouble().toString(), // Simple unique ID
      title: title,
    );
    _tasks.add(newTodo);
    notifyListeners();
  }

  void toggleTaskStatus(String id) {
    final taskIndex = _tasks.indexWhere((task) => task.id == id);
    if (taskIndex != -1) {
      _tasks[taskIndex].isDone = !_tasks[taskIndex].isDone;
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  void setFilter(String newFilter) {
    _filter = newFilter;
    notifyListeners();
  }
}
