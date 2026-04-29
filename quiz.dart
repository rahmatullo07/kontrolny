import 'dart:io';

class InputHelper {
  static int? getValidInput(int maxOption) {
    while (true) {
      stdout.write('Ваш ответ (1-$maxOption, или 0 для выхода): ');
      String? input = stdin.readLineSync();

      if (input == null || input.isEmpty) continue;

      int? choice = int.tryParse(input);

      if (choice == 0) return -1;

      if (choice != null && choice > 0 && choice <= maxOption) {
        return choice;
      }

      print('Ошибка: введите число от 1 до $maxOption.');
    }
  }
}