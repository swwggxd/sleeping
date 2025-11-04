import 'package:flutter/material.dart';
import '../services/sleep_tracker.dart';

class SleepTrackingScreen extends StatefulWidget {
  const SleepTrackingScreen({super.key});

  @override
  State<SleepTrackingScreen> createState() => _SleepTrackingScreenState();
}

class _SleepTrackingScreenState extends State<SleepTrackingScreen> {
  final SleepTracker _tracker = SleepTracker();
  Map<String, dynamic> _currentData = {};
  int _duration = 0;

  @override
  void initState() {
    super.initState();
    _startTracking();
  }

  void _startTracking() {
    _tracker.startTracking();
    
    _tracker.sleepDataStream.listen((data) {
      setState(() {
        _currentData = data;
        _duration = data['duration'] ?? 0;
      });
    });
  }

  void _stopTracking() async {
    final results = await _tracker.stopTracking();
    _tracker.dispose();
    
    _showSleepResults(results);
  }

  void _showSleepResults(Map<String, dynamic> results) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2D2D2D),  // ← ДОБАВЛЕН const
        title: const Text(  // ← ДОБАВЛЕН const
          'Результаты сна',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Длительность: ${_formatDuration(Duration(minutes: results['durationMinutes']))}',
              style: const TextStyle(color: Colors.white70),  // ← ДОБАВЛЕН const
            ),
            const SizedBox(height: 5),  // ← ДОБАВЛЕН const
            Text(
              'Качество: ${results['quality']}%',
              style: const TextStyle(color: Colors.white70),  // ← ДОБАВЛЕН const
            ),
            const SizedBox(height: 5),  // ← ДОБАВЛЕН const
            Text(
              'Начало: ${_formatTime(DateTime.parse(results['startTime']))}',
              style: const TextStyle(color: Colors.white70),  // ← ДОБАВЛЕН const
            ),
            Text(
              'Конец: ${_formatTime(DateTime.parse(results['endTime']))}',
              style: const TextStyle(color: Colors.white70),  // ← ДОБАВЛЕН const
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(  // ← ДОБАВЛЕН const
              'OK',
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      ),
    ).then((_) => Navigator.pop(context));
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    return '${hours}ч ${minutes}м';
  }

  String _formatTime(DateTime time) {
    return time.toString().substring(11, 16);
  }

  @override
  void dispose() {
    _tracker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Отслеживание сна'),  // ← ДОБАВЛЕН const
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: const Color(0xFF121212),  // ← ДОБАВЛЕН const
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(20),  // ← ДОБАВЛЕН const
              padding: const EdgeInsets.all(20),  // ← ДОБАВЛЕН const
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),  // ← ДОБАВЛЕН const
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [  // ← ДОБАВЛЕН const
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(  // ← ДОБАВЛЕН const
                    Icons.nightlight_round,
                    size: 80,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 10),  // ← ДОБАВЛЕН const
                  Text(
                    _currentData['sleepPhase'] ?? 'Запуск отслеживания...',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),  // ← ДОБАВЛЕН const
                  Text(
                    'Длительность: ${_formatDuration(Duration(minutes: _duration))}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.all(20),  // ← ДОБАВЛЕН const
                padding: const EdgeInsets.all(20),  // ← ДОБАВЛЕН const
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),  // ← ДОБАВЛЕН const
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(  // ← ДОБАВЛЕН const
                      'Детали сна',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15),  // ← ДОБАВЛЕН const
                    _buildInfoRow('Активность', '${(_currentData['movement'] ?? 0.0).toStringAsFixed(2)}'),
                    _buildInfoRow('Время начала', _formatTime(DateTime.now().subtract(const Duration(minutes: 0)))),
                    _buildInfoRow('Текущее время', _formatTime(DateTime.now())),
                    const Spacer(),  // ← ДОБАВЛЕН const
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: _stopTracking,
                        icon: const Icon(Icons.stop),  // ← ДОБАВЛЕН const
                        label: const Text('Завершить сон'),  // ← ДОБАВЛЕН const
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),  // ← ДОБАВЛЕН const
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),  // ← ДОБАВЛЕН const
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}