import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/task_card.dart';
import '../utils/constants.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    tasks = Task.getSampleTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tasks'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => _showAddTaskDialog(),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 800) {
            return _buildMobileLayout();
          } else {
            return _buildTabletLayout();
          }
        },
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppConstants.padding),
      child: Column(
        children: [
          _buildTaskColumn('To Do', TaskStatus.todo),
          SizedBox(height: 16),
          _buildTaskColumn('In Progress', TaskStatus.inProgress),
          SizedBox(height: 16),
          _buildTaskColumn('Done', TaskStatus.done),
        ],
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildTaskColumn('To Do', TaskStatus.todo)),
        Expanded(child: _buildTaskColumn('In Progress', TaskStatus.inProgress)),
        Expanded(child: _buildTaskColumn('Done', TaskStatus.done)),
      ],
    );
  }

  Widget _buildTaskColumn(String title, TaskStatus status) {
    final columnTasks = tasks.where((t) => t.status == status).toList();
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('$title (${columnTasks.length})',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...columnTasks.map((task) => TaskCard(
                  task: task,
                  onStatusChanged: (newStatus) {
                    setState(() {
                      final index = tasks.indexWhere((t) => t.id == task.id);
                      tasks[index].status = newStatus;
                    });
                  },
                )),
          ],
        ),
      ),
    );
  }

  void _showAddTaskDialog() {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    TaskPriority selectedPriority = TaskPriority.medium;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add New Task'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Task Title'),
            ),
            TextField(
              controller: descController,
              decoration: InputDecoration(labelText: 'Description'),
              maxLines: 2,
            ),
            DropdownButtonFormField<TaskPriority>(
              initialValue: selectedPriority,
              items: TaskPriority.values.map((p) {
                return DropdownMenuItem(value: p, child: Text(p.displayName));
              }).toList(),
              onChanged: (value) => selectedPriority = value!,
              decoration: InputDecoration(labelText: 'Priority'),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              setState(() {
                tasks.add(Task(
                  id: DateTime.now().toString(),
                  title: titleController.text,
                  description: descController.text,
                  priority: selectedPriority,
                  status: TaskStatus.todo,
                  assignedTo: 'Current User',
                  dueDate: DateTime.now().add(Duration(days: 3)),
                ));
              });
              Navigator.pop(context);
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }
}
