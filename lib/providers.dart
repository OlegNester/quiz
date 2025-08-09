import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/local_storage_service.dart';
import 'data/quiz_repository.dart';
import 'state/quiz_notifier.dart';
import 'state/quiz_state.dart';

final repoProvider = Provider((ref) => QuizRepository());
final storageProvider = Provider((ref) => LocalStorageService());

final quizProvider =
StateNotifierProvider<QuizNotifier, AsyncValue<QuizState>>((ref) {
  return QuizNotifier(
    repo: ref.read(repoProvider),
    storage: ref.read(storageProvider),
  );
});