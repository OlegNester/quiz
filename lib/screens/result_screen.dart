import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'quiz_screen.dart';

class ResultArgs {
  final int correct;
  final int total;
  const ResultArgs({required this.correct, required this.total});
}

class ResultScreen extends ConsumerWidget {
  static const route = '/result';
  final ResultArgs args;
  const ResultScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final percent = (args.correct / args.total * 100).round();
    return Scaffold(
      appBar: AppBar(title: const Text('Результат')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Правильних відповідей', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text('${args.correct} / ${args.total}',
                  style: Theme.of(context).textTheme.displayMedium),
              const SizedBox(height: 8),
              Text('$percent%', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => ref.read(quizProvider.notifier).restart().then((_) {
                  if (context.mounted) {
                    Navigator.pushReplacementNamed(context, QuizScreen.route);
                  }
                }),
                icon: const Icon(Icons.replay),
                label: const Text('Пройти ще раз'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}