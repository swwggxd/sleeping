import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/sleep_tracking_screen.dart';

void main() {
  runApp(const SleepMonitorApp());
}

class SleepMonitorApp extends StatelessWidget {
  const SleepMonitorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Монитор сна',
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.dark(
          primary: Colors.blue[700]!,
          secondary: Colors.blue[500]!,
          surface: const Color(0xFF121212),
          background: const Color(0xFF121212),
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue[700],
          elevation: 0,
        ),
        dialogTheme: const DialogThemeData(  // ← ИСПРАВЛЕНО НА DialogThemeData
          backgroundColor: Color(0xFF1E1E1E),
        ),
      ),
      routes: {
        '/': (context) => const HomeScreen(),
        '/sleep_tracking': (context) => const SleepTrackingScreen(),
      },
    );
  }
}