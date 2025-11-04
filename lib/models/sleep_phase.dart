enum SleepPhaseType {
  deep,
  light,
  rem,
  awake,
}

class SleepPhase {
  final SleepPhaseType type;
  final DateTime startTime;
  final DateTime endTime;
  
  SleepPhase({
    required this.type,
    required this.startTime,
    required this.endTime,
  });
}