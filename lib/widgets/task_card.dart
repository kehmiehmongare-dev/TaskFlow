import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final Function(TaskStatus) onStatusChanged;

  const TaskCard(
      {super.key, required this.task, required this.onStatusChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(task.title,
                        style: TextStyle(fontWeight: FontWeight.bold))),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: task.priority.color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(task.priority.displayName,
                      style:
                          TextStyle(color: task.priority.color, fontSize: 12)),
                ),
              ],
            ),
            SizedBox(height: 4),
            Text(task.description,
                style: TextStyle(fontSize: 12, color: Colors.grey)),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.person, size: 14),
                    SizedBox(width: 4),
                    Text(task.assignedTo, style: TextStyle(fontSize: 12)),
                  ],
                ),
                DropdownButton<TaskStatus>(
                  value: task.status,
                  items: TaskStatus.values.map((s) {
                    return DropdownMenuItem(
                        value: s,
                        child: Text(s.displayName,
                            style: TextStyle(fontSize: 12)));
                  }).toList(),
                  onChanged: (value) => onStatusChanged(value!),
                  underline: SizedBox(),
                  icon: Icon(Icons.more_vert, size: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
