import 'package:flutter/cupertino.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../application/stopwatch_bloc.dart';

class StopwatchScreen extends StatefulWidget {
  const StopwatchScreen({super.key});

  @override
  State<StopwatchScreen> createState() => _StopwatchScreenState();
}

class _StopwatchScreenState extends State<StopwatchScreen> with SingleTickerProviderStateMixin {
  late final Ticker _ticker;

  @override
  void initState() {
    super.initState();
    // Sincroniza con el render loop (mejor que Timer para UI fluida).
    _ticker = createTicker((_) {
      // Rebuild por frame; el tiempo mostrado lo lee del Bloc/Service (Stopwatch real).
      if (mounted) setState(() {});
    });
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  String _formatHMSms(Duration d) {
    final totalMs = d.inMilliseconds;
    final hours = (totalMs ~/ 3600000).toString().padLeft(2, '0');
    final minutes = ((totalMs % 3600000) ~/ 60000).toString().padLeft(2, '0');
    final seconds = ((totalMs % 60000) ~/ 1000).toString().padLeft(2, '0');
    final millis = (totalMs % 1000).toString().padLeft(3, '0');
    return '$hours:$minutes:$seconds.$millis';
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Cronómetro (Bloc + Ticker)')),
      child: SafeArea(
        child: BlocBuilder<StopwatchBloc, StopwatchState>(
          buildWhen: (prev, curr) => prev.isRunning != curr.isRunning || prev.lastSnapshot != curr.lastSnapshot,
          builder: (context, state) {
            final bloc = context.read<StopwatchBloc>();
            final elapsed = bloc.currentElapsed; // lectura precisa (Stopwatch)
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Tiempo grande estilo reloj
                    Text(
                      _formatHMSms(elapsed),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontFeatures: [FontFeature.tabularFigures()], fontSize: 56, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 28),

                    // Botones Cupertino
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Start/Pause
                        CupertinoButton.filled(
                          onPressed: () {
                            if (state.isRunning) {
                              context.read<StopwatchBloc>().add(StopwatchPaused());
                            } else {
                              context.read<StopwatchBloc>().add(StopwatchStarted());
                            }
                          },
                          child: Text(state.isRunning ? 'Pausar' : 'Iniciar'),
                        ),
                        const SizedBox(width: 16),
                        // Reset
                        CupertinoButton(
                          onPressed: () {
                            context.read<StopwatchBloc>().add(StopwatchReset());
                          },
                          child: const Text('Reiniciar'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Estado informativo
                    Text(
                      state.isRunning ? 'En ejecución (sin Timer para medir)' : 'En pausa',
                      style: const TextStyle(color: CupertinoColors.systemGrey),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
