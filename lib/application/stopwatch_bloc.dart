import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../domain/stopwatch_service.dart';

/// ---------- Events ----------
abstract class StopwatchEvent extends Equatable {
  const StopwatchEvent();
  @override
  List<Object?> get props => [];
}

class StopwatchStarted extends StopwatchEvent {}

class StopwatchPaused extends StopwatchEvent {}

class StopwatchReset extends StopwatchEvent {}

/// ---------- State ----------
class StopwatchState extends Equatable {
  final bool isRunning;

  /// Fotograma de referencia del último tiempo (útil en transiciones)
  final Duration lastSnapshot;

  const StopwatchState({required this.isRunning, required this.lastSnapshot});

  StopwatchState copyWith({bool? isRunning, Duration? lastSnapshot}) =>
      StopwatchState(isRunning: isRunning ?? this.isRunning, lastSnapshot: lastSnapshot ?? this.lastSnapshot);

  @override
  List<Object?> get props => [isRunning, lastSnapshot];

  static StopwatchState initial() => const StopwatchState(isRunning: false, lastSnapshot: Duration.zero);
}

/// ---------- Bloc ----------
class StopwatchBloc extends Bloc<StopwatchEvent, StopwatchState> {
  final StopwatchService _service;

  StopwatchBloc(this._service) : super(StopwatchState.initial()) {
    on<StopwatchStarted>((_, emit) {
      _service.start();
      emit(state.copyWith(isRunning: true, lastSnapshot: _service.elapsed));
    });

    on<StopwatchPaused>((_, emit) {
      _service.pause();
      emit(state.copyWith(isRunning: false, lastSnapshot: _service.elapsed));
    });

    on<StopwatchReset>((_, emit) {
      _service.reset();
      emit(StopwatchState.initial());
    });
  }

  /// Lectura precisa del tiempo actual (la UI puede consultarlo por frame).
  Duration get currentElapsed => _service.elapsed;
}
