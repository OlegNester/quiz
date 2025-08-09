class QuizResult {
  final DateTime date;
  final int correct;
  final int total;

  const QuizResult({required this.date, required this.correct, required this.total});

  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String(),
    'correct': correct,
    'total': total,
  };

  factory QuizResult.fromJson(Map<String, dynamic> json) => QuizResult(
    date: DateTime.parse(json['date'] as String),
    correct: json['correct'] as int,
    total: json['total'] as int,
  );
}