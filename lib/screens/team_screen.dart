import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TeamScreen extends StatelessWidget {
  const TeamScreen({super.key});

  final List<Map<String, dynamic>> teamMembers = const [
    {'name': 'Alex Chen', 'role': 'Project Lead', 'tasks': 12, 'avatar': 'A'},
    {'name': 'Mary Johnson', 'role': 'Senior Developer', 'tasks': 8, 'avatar': 'M'},
    {'name': 'John Smith', 'role': 'Frontend Dev', 'tasks': 6, 'avatar': 'J'},
    {'name': 'Sarah Williams', 'role': 'QA Engineer', 'tasks': 9, 'avatar': 'S'},
    {'name': 'David Brown', 'role': 'Backend Dev', 'tasks': 7, 'avatar': 'D'},
  ];

  final List<Map<String, dynamic>> projects = const [
    {'name': 'Mobile App', 'progress': 0.65},
    {'name': 'Web Portal', 'progress': 0.95},
    {'name': 'API Gateway', 'progress': 0.45},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Team')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppConstants.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('👥 Team Members (${teamMembers.length})'),
            SizedBox(height: 12),
            ...teamMembers.map((member) => _buildTeamCard(member)),
            SizedBox(height: 24),
            _buildSectionHeader('📁 Active Projects'),
            SizedBox(height: 12),
            ...projects.map((project) => _buildProjectCard(project)),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  }

  Widget _buildTeamCard(Map<String, dynamic> member) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Text(member['avatar'], style: TextStyle(color: Colors.white)),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(member['name'], style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(member['role'], style: TextStyle(fontSize: 12, color: Colors.grey)),
                  Text('${member['tasks']} tasks', style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(icon: Icon(Icons.message, size: 20), onPressed: () {}),
                IconButton(icon: Icon(Icons.assignment_ind, size: 20), onPressed: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard(Map<String, dynamic> project) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(project['name'], style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: project['progress'],
                    backgroundColor: Colors.grey[300],
                    color: AppColors.secondary,
                  ),
                ),
                SizedBox(width: 8),
                Text('${(project['progress'] * 100).toInt()}%'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}