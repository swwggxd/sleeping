import 'package:flutter/material.dart';

class StartSleepButton extends StatelessWidget {
  const StartSleepButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.pushNamed(context, '/sleep_tracking');
      },
      icon: const Icon(Icons.nightlight_round),
      label: const Text('Начать отслеживание сна'),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      ),
    );
  }
}