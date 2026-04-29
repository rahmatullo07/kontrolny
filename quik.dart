import 'main.dart';

abstract class Question {
  final String _text;
  final List<String> _options;
  final int _correctOptionIndex;
  final Difficulty difficulty;

  static int totalQuestionsCreated = 0;

  Question(this._text, this._options, this._correctOptionIndex, this.difficulty) {
    totalQuestionsCreated++;
  }

  String get text => _text;
  List<String> get options => _options;

  void display();

  bool isCorrect(int answer) => answer == _correctOptionIndex;
}

class MultipleChoiceQuestion extends Question {
  MultipleChoiceQuestion(String text, List<String> options, int correctIndex, Difficulty diff)
      : super(text, options, correctIndex, diff);

  @override
  void display() {
    print('\n[Сложность: ${difficulty.name.toUpperCase()}]');
    print('Вопрос: $text');
    for (var i = 0; i < options.length; i++) {
      print('${i + 1}. ${options[i]}');
    }
  }
}

class TrueFalseQuestion extends Question {
  TrueFalseQuestion(String text, bool isTrue, Difficulty diff)
      : super(text, ['Правда', 'Ложь'], isTrue ? 1 : 2, diff);

  @override
  void display() {
    print('\n[Сложность: ${difficulty.name.toUpperCase()}]');
    print('Правда или Ложь: $text');
    print('1. Правда\n2. Ложь');
  }
}