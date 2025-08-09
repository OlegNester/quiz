import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/quiz_result.dart';
import '../data/quiz_repository.dart';
import '../data/local_storage_service.dart';
import 'quiz_state.dart';

class QuizNotifier extends StateNotifier<AsyncValue<QuizState>> {
  final QuizRepository repo;
  final LocalStorageService storage;

  QuizNotifier({required this.repo, required this.storage})
      : super(const AsyncLoading()) {
    _load();
  }

  Future<void> _load() async {
    try {
      final qs = repo.fetchQuestions();
      state = AsyncData(QuizState(questions: qs));
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<bool> answer(int selected) async {
    final value = state.value;
    if (value == null) return false;

    final isCorrect = selected == value.current.correctIndex;
    var next = value.copyWith(correct: value.correct + (isCorrect ? 1 : 0));

    final last = value.index == value.questions.length - 1;
    if (last) {
      next = next.copyWith(isFinished: true);
      state = AsyncData(next);
      await storage.addResult(
        QuizResult(date: DateTime.now(), correct: next.correct, total: next.questions.length),
      );
      return true;
    } else {
      next = next.copyWith(index: value.index + 1);
      state = AsyncData(next);
      return false;
    }
  }

  Future<void> restart() async {
    state = const AsyncLoading();
    await _load();
  }
}