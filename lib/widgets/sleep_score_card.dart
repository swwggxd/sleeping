import 'package:flutter/material.dart';

class SleepScoreCard extends StatelessWidget {
  final Map<String, dynamic> sleepStats;
  
  const SleepScoreCard({super.key, required this.sleepStats});

  @override
  Widget build(BuildContext context) {
    final averageQuality = sleepStats['averageQuality'] ?? 0;
    final averageDuration = sleepStats['averageDuration'] ?? 0;
    final totalSessions = sleepStats['totalSessions'] ?? 0;
    final averageBedTime = sleepStats['averageBedTime'] ?? '--:--';

    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue[700]!, Colors.blue[900]!],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Среднее качество сна',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 10),
          Text(
            '$averageQuality%',
            style: TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 15),
          LinearProgressIndicator(
            value: averageQuality / 100,
            backgroundColor: Colors.blue[800],
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('${averageDuration ~/ 60}ч', 'Среднее время'),
              _buildStatItem('$totalSessions', 'Всего ночей'),
              _buildStatItem(averageBedTime, 'Время отхода'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}