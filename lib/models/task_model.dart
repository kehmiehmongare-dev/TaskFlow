import 'package:flutter/material.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final TaskPriority priority;
  TaskStatus status;  // Made mutable (can change)
  final String assignedTo;
  final DateTime dueDate;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.status,
    required this.assignedTo,
    required this.dueDate,
  });

  // Sample data
  static List<Task> getSampleTasks() {
    return [
      Task(
        id: '1',
        title: 'Build REST API',
        description: 'Create endpoints for user auth',
        priority: TaskPriority.high,
        status: TaskStatus.todo,
        assignedTo: 'Alex',
        dueDate: DateTime.now().add(const Duration(days: 2)),
      ),
      Task(
        id: '2',
        title: 'Design UI Screens',
        description: 'Figma wireframes for all screens',
        priority: TaskPriority.medium,
        status: TaskStatus.inProgress,
        assignedTo: 'Mary',
        dueDate: DateTime.now().add(const Duration(days: 3)),
      ),
      Task(
        id: '3',
        title: 'Write Documentation',
        description: 'API docs and user guide',
        priority: TaskPriority.low,
        status: TaskStatus.todo,
        assignedTo: 'John',
        dueDate: DateTime.now().add(const Duration(days: 5)),
      ),
      Task(
        id: '4',
        title: 'Unit Testing',
        description: 'Write tests for all modules',
        priority: TaskPriority.high,
        status: TaskStatus.inProgress,
        assignedTo: 'Sarah',
        dueDate: DateTime.now().add(const Duration(days: 1)),
      ),
      Task(
        id: '5',
        title: 'Deploy to Production',
        description: 'Setup CI/CD pipeline',
        priority: TaskPriority.medium,
        status: TaskStatus.done,
        assignedTo: 'Alex',
        dueDate: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }
}

enum TaskPriority { low, medium, high }
enum TaskStatus { todo, inProgress, done }

extension TaskPriorityExt on TaskPriority {
  String get displayName {
    switch (this) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }

  Color get color {
    switch (this) {
      case TaskPriority.low:
        return Colors.green;
      case TaskPriority.medium:
        return Colors.orange;
      case TaskPriority.high:
        return Colors.red;
    }
  }
}

extension TaskStatusExt on TaskStatus {
  String get displayName {
    switch (this) {
      case TaskStatus.todo:
        return 'To Do';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.done:
        return 'Done';
    }
  }
}