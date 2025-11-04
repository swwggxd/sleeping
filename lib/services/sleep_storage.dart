import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SleepStorage {
  static const String _sleepSessionsKey = 'sleep_sessions';
  static const String _sleepStatsKey = 'sleep_stats';

  // Сохранить сессию сна
  static Future<void> saveSleepSession(Map<String, dynamic> session) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Получаем существующие сессии
    final existingSessions = await getSleepSessions();
    existingSessions.add(session);
    
    // Сохраняем обновленный список
    await prefs.setString(_sleepSessionsKey, json.encode(existingSessions));
    
    // Обновляем статистику
    await _updateSleepStats(existingSessions);
  }

  // Получить все сессии сна
  static Future<List<Map<String, dynamic>>> getSleepSessions() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      final sessionsJson = prefs.getString(_sleepSessionsKey);
      if (sessionsJson == null) return [];
      final sessionsList = json.decode(sessionsJson) as List;
      return sessionsList.cast<Map<String, dynamic>>();
    } catch (e) {
      return [];
    }
  }

  // Получить статистику сна
  static Future<Map<String, dynamic>> getSleepStats() async {
    final prefs = await SharedPreferences.getInstance();
    final statsJson = prefs.getString(_sleepStatsKey);
    
    if (statsJson != null) {
      return Map<String, dynamic>.from(json.decode(statsJson));
    }
    
    // Статистика по умолчанию
    return {
      'averageQuality': 0,
      'averageDuration': 0,
      'totalSessions': 0,
      'averageBedTime': '--:--',
    };
  }

  // Обновить статистику
  static Future<void> _updateSleepStats(List<Map<String, dynamic>> sessions) async {
    if (sessions.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    
    // Рассчитываем средние значения - ИСПРАВЛЕННАЯ ЧАСТЬ
    double totalQuality = 0;
    int totalDuration = 0;
    
    for (final session in sessions) {
      totalQuality += (session['quality'] as int).toDouble();
      totalDuration += session['durationMinutes'] as int;
    }
    
    final stats = {
      'averageQuality': (totalQuality / sessions.length).round(),
      'averageDuration': (totalDuration / sessions.length).round(),
      'totalSessions': sessions.length,
      'averageBedTime': _calculateAverageBedTime(sessions),
    };
    
    await prefs.setString(_sleepStatsKey, json.encode(stats));
  }

  static String _calculateAverageBedTime(List<Map<String, dynamic>> sessions) {
    if (sessions.isEmpty) return '--:--';
    
    final bedTimes = sessions
        .where((session) => session['startTime'] != null)
        .map((session) {
          final time = DateTime.parse(session['startTime']);
          return time.hour * 60 + time.minute;
        })
        .toList();
    
    if (bedTimes.isEmpty) return '--:--';
    
    final averageMinutes = bedTimes.reduce((a, b) => a + b) ~/ bedTimes.length;
    final hours = (averageMinutes ~/ 60).toString().padLeft(2, '0');
    final minutes = (averageMinutes % 60).toString().padLeft(2, '0');
    
    return '$hours:$minutes';
  }
}