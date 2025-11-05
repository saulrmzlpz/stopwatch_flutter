import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'application/stopwatch_bloc.dart';
import 'domain/stopwatch_service.dart';
import 'presentation/stopwatch_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final service = StopwatchService();
  runApp(AppRoot(service: service));
}

class AppRoot extends StatelessWidget {
  final StopwatchService service;
  const AppRoot({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StopwatchBloc(service),
      child: const CupertinoApp(debugShowCheckedModeBanner: false, home: StopwatchScreen()),
    );
  }
}
