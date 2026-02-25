import 'package:flutter/material.dart';
import 'package:task_manager/services/api_servise.dart';
import '../models/task_model.dart';


class TaskProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Task> _tasks = [];
  List<Task> _filteredTasks = [];

  bool isLoading = false;
  String? error;

  String _filter = "All";

  List<Task> get tasks => _filteredTasks;

  Future<void> fetchTasks() async {
    try {
      isLoading = true;
      notifyListeners();

      _tasks = await _apiService.fetchTasks();
      applyFilter(_filter);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      error = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }

  void applyFilter(String filter) {
    _filter = filter;

    if (filter == "Completed") {
      _filteredTasks = _tasks.where((t) => t.completed).toList();
    } else if (filter == "Pending") {
      _filteredTasks = _tasks.where((t) => !t.completed).toList();
    } else {
      _filteredTasks = _tasks;
    }

    notifyListeners();
  }
}