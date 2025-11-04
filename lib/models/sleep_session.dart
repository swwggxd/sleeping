import 'sleep_phase.dart';
import 'snoring_event.dart';

class SleepSession {
  final DateTime startTime;
  DateTime? endTime;
  final List<SleepPhase> phases;
  final int? score;
  final List<SnoringEvent> snoringEvents;
  
  SleepSession({
    required this.startTime,
    this.endTime,
    required this.phases,
    this.score,
    required this.snoringEvents,
  });
}