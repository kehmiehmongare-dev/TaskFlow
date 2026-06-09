import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  bool _isPremium = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Analytics')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppConstants.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPremiumBanner(),
            SizedBox(height: 16),
            _buildProductivityCard(),
            SizedBox(height: 16),
            _buildBurnDownChart(),
            SizedBox(height: 16),
            _buildInsightsCard(),
            SizedBox(height: 16),
            _buildExportButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumBanner() {
    if (_isPremium) return SizedBox.shrink();
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.primary, Colors.purple]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Unlock Premium', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              Text('Get full analytics & reports', style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => _isPremium = true);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Premium unlocked! (Demo)')),
              );
            },
            child: Text('Upgrade \$9.99/mo'),
          ),
        ],
      ),
    );
  }

  Widget _buildProductivityCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Team Productivity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text('92%', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                      Text('This week', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text('+15%', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      Text('VS last week', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            LinearProgressIndicator(value: 0.92, backgroundColor: Colors.grey[300], color: AppColors.secondary),
          ],
        ),
      ),
    );
  }

  Widget _buildBurnDownChart() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Burndown Chart', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            SizedBox(
              height: 150,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildChartBar('Mon', 40),
                  _buildChartBar('Tue', 35),
                  _buildChartBar('Wed', 28),
                  _buildChartBar('Thu', 20),
                  _buildChartBar('Fri', 12),
                  _buildChartBar('Sat', 5),
                  _buildChartBar('Sun', 0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartBar(String day, double height) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            height: height,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          SizedBox(height: 8),
          Text(day, style: TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildInsightsCard() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Insights', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            _buildInsightItem(Icons.check_circle, 'Avg completion: 2.4 days', Colors.green),
            _buildInsightItem(Icons.warning, '3 overdue tasks', Colors.orange),
            _buildInsightItem(Icons.trending_up, 'Team velocity: +15%', Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightItem(IconData icon, String text, Color color) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          SizedBox(width: 12),
          Text(text),
        ],
      ),
    );
  }

  Widget _buildExportButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Report exported! (Demo)')),
          );
        },
        icon: Icon(Icons.download),
        label: Text('Export Report (PDF/CSV)'),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16),
          backgroundColor: AppColors.primary,
        ),
      ),
    );
  }
}