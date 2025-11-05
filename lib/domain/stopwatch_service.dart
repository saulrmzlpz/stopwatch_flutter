/// Dominio: encapsula la medición real del tiempo.
/// No depende de Flutter ni de Bloc.
class StopwatchService {
  final Stopwatch _sw = Stopwatch();

  void start() => _sw.start();
  void pause() => _sw.stop();
  void reset() => _sw.reset();

  bool get isRunning => _sw.isRunning;
  Duration get elapsed => _sw.elapsed;
}
