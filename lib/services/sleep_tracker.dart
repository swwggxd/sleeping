import 'dart:async';
import 'package:sensors/sensors.dart';
import 'sleep_storage.dart';

class SleepTracker {
  final List<StreamSubscription<AccelerometerEvent>> _streamSubscriptions = [];
  final List<double> _movementData = [];
  DateTime? _sleepStartTime;
  Timer? _simulationTimer;
  
  final _sleepDataController = StreamController<Map<String, dynamic>>();
  Stream<Map<String, dynamic>> get sleepDataStream => _sleepDataController.stream;
  
  void startTracking() {
    _sleepStartTime = DateTime.now();
    _movementData.clear();
    
    _startDataSimulation();
  }
  
  void _startDataSimulation() {
    int simulationCount = 0;
    _simulationTimer = Timer.periodic(Duration(seconds: 2), (timer) {
      simulationCount++;
      
      double movement;
      String sleepPhase;
      
      if (simulationCount % 10 < 7) {
        movement = 0.1 + (simulationCount % 100) / 1000;
        sleepPhase = "Глубокий сон";
      } else if (simulationCount % 10 < 9) {
        movement = 0.5 + (simulationCount % 100) / 500;
        sleepPhase = "REM сон";
      } else {
        movement = 1.0 + (simulationCount % 100) / 200;
        sleepPhase = "Бодрствование";
      }
      
      _movementData.add(movement);
      
      _sleepDataController.add({
        'movement': movement,
        'sleepPhase': sleepPhase,
        'duration': DateTime.now().difference(_sleepStartTime!).inMinutes,
        'time': DateTime.now().toString(),
      });
    });
  }
  
  Future<Map<String, dynamic>> stopTracking() async {
    final endTime = DateTime.now();
    final duration = endTime.difference(_sleepStartTime!);
    final durationMinutes = duration.inMinutes;
    
    _simulationTimer?.cancel();
    for (final subscription in _streamSubscriptions) {
      subscription.cancel();
    }
    _streamSubscriptions.clear();
    
    // Рассчитываем качество сна
    final averageMovement = _calculateAverageMovement();
    final quality = ((1 - averageMovement.clamp(0, 1)) * 100).round();
    
    // Сохраняем сессию
    final session = {
      'startTime': _sleepStartTime!.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'quality': quality,
      'averageMovement': averageMovement,
      'date': _sleepStartTime!.toString().substring(0, 10),
    };
    
    await SleepStorage.saveSleepSession(session);
    
    return session;
  }
  
  double _calculateAverageMovement() {
    if (_movementData.isEmpty) return 0.0;
    return _movementData.reduce((a, b) => a + b) / _movementData.length;
  }
  
  void dispose() {
    _simulationTimer?.cancel();
    for (final subscription in _streamSubscriptions) {
      subscription.cancel();
    }
    _sleepDataController.close();
  }
}