// time_state.dart
import 'package:equatable/equatable.dart';

enum ClockType { digital, analog, both }

class TimeState extends Equatable {
  final DateTime now;
  final bool is24Hour;
  final bool showClock;
  final ClockType clockType;

  const TimeState(
    this.now, {
    this.is24Hour = false,
    this.showClock = true,
    this.clockType = ClockType.digital,
  });

  String get hour => is24Hour ? now.hour.toString().padLeft(2, '0') : (now.hour % 12).toString().padLeft(2, '0');
  String get minute => now.minute.toString().padLeft(2, '0');
  String get second => now.second.toString().padLeft(2, '0');

  TimeState copyWith({
    DateTime? now,
    bool? is24Hour,
    bool? showClock,
    ClockType? clockType,
  }) {
    return TimeState(
      now ?? this.now,
      is24Hour: is24Hour ?? this.is24Hour,
      showClock: showClock ?? this.showClock,
      clockType: clockType ?? this.clockType,
    );
  }

  @override
  List<Object?> get props => [now, is24Hour, showClock, clockType];
}
