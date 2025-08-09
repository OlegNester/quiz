import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'result_screen.dart';
import 'history_screen.dart';

class QuizScreen extends ConsumerWidget {
  static const route = '/';
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(quizProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Вікторина'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, HistoryScreen.route),
            icon: const Icon(Icons.history),
            tooltip: 'Історія',
          ),
        ],
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Помилка: $e')),
        data: (data) => AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _QuestionView(
            key: ValueKey('q_${data.index}_${data.isFinished}'),
          ),
        ),
      ),
    );
  }
}

class _QuestionView extends ConsumerWidget {
  const _QuestionView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(quizProvider).value!;
    if (data.isFinished) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(
          context,
          ResultScreen.route,
          arguments: ResultArgs(correct: data.correct, total: data.questions.length),
        );
      });
      return const SizedBox.shrink();
    }

    final q = data.current;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LinearProgressIndicator(value: (data.index + 1) / data.questions.length),
          const SizedBox(height: 24),
          Text('Питання ${data.index + 1} з ${data.questions.length}',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Text(q.text, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 24),
          ...List.generate(q.options.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ElevatedButton(
                onPressed: () async {
                  final finished = await ref.read(quizProvider.notifier).answer(i);
                  if (finished && context.mounted) {
                    Navigator.pushReplacementNamed(
                      context,
                      ResultScreen.route,
                      arguments: ResultArgs(correct: data.correct +
                          ((i == q.correctIndex) ? 1 : 0), total: data.questions.length),
                    );
                  }
                },
                child: Text(q.options[i]),
              ),
            );
          }),
        ],
      ),
    );
  }
}