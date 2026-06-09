import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/bottom_nav_bar.dart';
import 'tasks_screen.dart';
import 'team_screen.dart';
import 'analytics_screen.dart';
import '../widgets/progress_chart.dart';

class DashboardScreen extends StatefulWidget {
  final String role;
  const DashboardScreen({super.key, required this.role});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      DashboardContent(role: widget.role),
      TasksScreen(),
      TeamScreen(),
      AnalyticsScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class DashboardContent extends StatelessWidget {
  final String role;
  const DashboardContent({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Chip(
              label: Text(role.toUpperCase()),
              backgroundColor: Colors.white24,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppConstants.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text('Here\'s what\'s happening today.'),
            SizedBox(height: 24),
            Row(
              children: [
                _buildStatCard('24', 'Total Tasks', Icons.task, Colors.blue),
                SizedBox(width: 12),
                _buildStatCard('12', 'Completed', Icons.check_circle, Colors.green),
                SizedBox(width: 12),
                _buildStatCard('89%', 'Productivity', Icons.trending_up, Colors.orange),
              ],
            ),
            SizedBox(height: 24),
            _buildSectionHeader('📈 Project Progress'),
            SizedBox(height: 12),
            _buildProgressItem('Mobile App', 0.65),
            _buildProgressItem('Web Portal', 0.95),
            _buildProgressItem('API Gateway', 0.45),
            SizedBox(height: 24),
            _buildSectionHeader('🔥 Team Performance'),
            SizedBox(height: 12),
            _buildTeamMember('Alex Chen', '8 tasks', 5),
            _buildTeamMember('Mary Johnson', '6 tasks', 4),
            _buildTeamMember('John Doe', '4 tasks', 3),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon, Color color) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              SizedBox(height: 8),
              Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Text(label, style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  }

  Widget _buildProgressItem(String title, double progress) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: ProgressChart(
        progress:progress,
        label:title,
        showPercentage: true,
      ),
    );
  }

  Widget _buildTeamMember(String name, String tasks, int rating) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(child: Text(name[0])),
        title: Text(name),
        subtitle: Text(tasks),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (i) => Icon(Icons.star, size: 16, color: i < rating ? Colors.amber : Colors.grey)),
        ),
      ),
    );
  }
}