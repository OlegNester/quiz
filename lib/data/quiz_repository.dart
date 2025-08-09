import 'models/question.dart';

class QuizRepository {
  List<Question> fetchQuestions() => const [
    Question(
      text: 'Столиця Канади?',
      options: ['Торонто', 'Оттава', 'Монреаль', 'Ванкувер'],
      correctIndex: 1,
    ),
    Question(
      text: 'Яка столиця Франції',
      options: ['Ліон', 'Париж', 'Марсель', 'Ніцца'],
      correctIndex: 1,
    ),
    Question(
      text: 'Скільки континентів на планеті Земля?',
      options: ['5', '6', '7', '8'],
      correctIndex: 2,
    ),
    Question(
      text: 'Хто винайшов лампочку?',
      options: ['Томас Едісон', 'Нікола Тесла', 'Альберт Ейнштейн', 'Олександр Белл'],
      correctIndex: 0,
    ),
  ];
}