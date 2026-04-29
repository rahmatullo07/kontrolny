import 'dart:io';
import 'quik.dart';
import 'quiz.dart';
import 'main.dart';

void main() {
  print('=== Добро пожаловать в Dart Quiz ===');
  stdout.write('Введите ваше имя: ');
  String name = stdin.readLineSync() ?? 'roma';
  print('Привет, $name! Начинаем.\n');

  List<Question> quizBank = [
    MultipleChoiceQuestion('Какой язык основной для Flutter?', ['Java', 'Dart', 'Swift'], 2, Difficulty.easy),
    TrueFalseQuestion('Dart поддерживает множественное наследование классов?', false, Difficulty.medium),
    MultipleChoiceQuestion('Что делает оператор ?? в Dart?', ['Деление', 'Проверка на null', 'Сравнение'], 2, Difficulty.hard),
  ];

  print('Загружено вопросов: ${Question.totalQuestionsCreated}');

  int score = 0;

  for (var question in quizBank) {
    question.display();
    
    int? userChoice = InputHelper.getValidInput(question.options.length);

    if (userChoice == -1) {
      print('\nВы решили выйти из викторины. До свидания, $name!');
      break;
    }

    if (question.isCorrect(userChoice!)) {
      print('Верно!');
      score++;
    } else {
      print('Неправильно!');
    }
  }

  var printFinalResult = (int s, int total) {
    double percent = (s / total) * 100;
    print('\n' + '=' * 20);
    print('ИТОГ ДЛЯ $name:');
    print('Очки: $s из $total (${percent.toStringAsFixed(1)}%)');
    print('=' * 20);
  };

  printFinalResult(score, quizBank.length);
}