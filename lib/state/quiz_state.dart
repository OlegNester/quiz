import '../data/models/question.dart';

class QuizState {
  final List<Question> questions;
  final int index;
  final int correct;
  final bool isFinished;

  const QuizState({
    required this.questions,
    this.index = 0,
    this.correct = 0,
    this.isFinished = false,
  });

  Question get current => questions[index];

  QuizState copyWith({
    List<Question>? questions,
    int? index,
    int? correct,
    bool? isFinished,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      index: index ?? this.index,
      correct: correct ?? this.correct,
      isFinished: isFinished ?? this.isFinished,
    );
  }
}