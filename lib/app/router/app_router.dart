import 'package:flutter/material.dart';

import '../../features/breathing_programs/domain/entities/breathing_program.dart';
import '../../features/guided_session/presentation/pages/guided_session_page.dart';
import '../../features/home/presentation/pages/home_page.dart';

class AppRouter {
  const AppRouter._();

  static const String home = '/';
  static const String guidedSession = '/guided-session';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case guidedSession:
        final args = settings.arguments;
        if (args is BreathingProgram) {
          return MaterialPageRoute<void>(
            builder: (_) => GuidedSessionPage(program: args),
            settings: settings,
          );
        }
        return _errorRoute(
          settings,
          'Guided session route requires a BreathingProgram argument.',
        );
      case home:
      default:
        return MaterialPageRoute<void>(
          builder: (_) => const HomePage(),
          settings: settings,
        );
    }
  }

  static Route<dynamic> _errorRoute(RouteSettings settings, String message) {
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Routing error')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(message, textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}
