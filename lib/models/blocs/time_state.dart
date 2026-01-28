// time_state.dart
import 'package:equatable/equatable.dart';

class TimeState extends Equatable {
  final DateTime now;
  final bool is24Hour;

  const TimeState(this.now, {this.is24Hour = false});

  String get hour => is24Hour ? now.hour.toString().padLeft(2, '0') : (now.hour % 12).toString().padLeft(2, '0');
  String get minute => now.minute.toString().padLeft(2, '0');
  String get second => now.second.toString().padLeft(2, '0');

  @override
  List<Object?> get props => [now, is24Hour];
}
