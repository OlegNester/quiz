import 'package:flutter/material.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';
import 'screens/history_screen.dart';

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case ResultScreen.route:
            final args = settings.arguments as ResultArgs;
            return _fade(ResultScreen(args: args));
          case HistoryScreen.route:
            return _fade(const HistoryScreen());
          case QuizScreen.route:
          default:
            return _fade(const QuizScreen());
        }
      },
      initialRoute: QuizScreen.route,
    );
  }

  PageRoute _fade(Widget page) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (c, a, s, child) =>
        FadeTransition(opacity: a, child: child),
    transitionDuration: const Duration(milliseconds: 250),
  );
}