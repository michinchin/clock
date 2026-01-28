// time_cubit.dart
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'time_state.dart';

class TimeCubit extends Cubit<TimeState> {
  Timer? _timer;

  TimeCubit() : super(TimeState(DateTime.now())) {
    _startTicker();
  }

  void _startTicker() {
    _timer = Timer.periodic(
      const Duration(milliseconds: 500),
      (_) {
        emit(TimeState(DateTime.now()));
      },
    );
  }
  

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
