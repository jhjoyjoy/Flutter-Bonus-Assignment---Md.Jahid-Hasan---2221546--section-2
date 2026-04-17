import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskManagementProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  TaskManagementProvider() {
    fetchTasks();
  }

  // Fetch tasks (real-time)
  void fetchTasks() {
    _firestore.collection('tasks').snapshots().listen((snapshot) {
      _tasks = snapshot.docs
          .map((doc) => Task.fromMap(doc.data(), doc.id))
          .toList();

      notifyListeners();
    });
  }

  // Add Task
  Future<void> addTask(String title, String subtitle) async {
    await _firestore.collection('tasks').add({
      'title': title,
      'subtitle': subtitle,
      'icon': 0,
    });
  }

  //Delete Task
  Future<void> deleteTask(String id) async {
    await _firestore.collection('tasks').doc(id).delete();
  }
}