
import 'dart:io';
import 'dart:math';
void main(List<String> arguments) {

  bool next = true;
  while (next)
  {

    print(" ______________КАЛЬКУЛЯТОР__________________ \n");
    print(" ГЛАВНОЕ МЕНЮ ");
    print("Выберите тип калькулятора: ");
    print(" 1) Арифметический калькулятор \n 2) Калькулятор сравнения чисел \n 3) Логический калькулятор \n 0) Для выхода из программы ");
    stdout.write("Введите номер: ");
    String? input = stdin.readLineSync();
    int num1 = -1;


    if (input != null && input.isNotEmpty)
    {
      num1 = int.parse(input);
      print('Ввод принят: $num');
    }
    else
    {
      print('Введено не корректное значение $num1');
    }


    switch(num1)
    {
      case 0:
        print("Программа закрыта ");
        next = false;
      break;
      case 1:

        print("Арифметический калькулятор \n ");

        stdout.write("Введите первое число: ");
        double? a = double.tryParse(stdin.readLineSync() ?? '');
        
        if (a == null) {
          print('Ошибка ввода первого числа!');
          break;
        }
        
        stdout.write("Введите второе число: ");
        double? b = double.tryParse(stdin.readLineSync() ?? '');
        
        if (b == null) {
          print('Ошибка ввода второго числа!');
          break;
        }



        print("Выберите оператор: ");
        print("+ Сложение");
        print("- Вычитание");
        print("* Умножение");
        print("/ Деление");
        print("~/ Целочисленное деление");
        print("% Остаток от деления");
        print("(^) pow() Возведение в степень");
        stdout.write("Введите символ: ");

        String? operation = stdin.readLineSync();
        switch (operation)
        {
          case '+':
            double result = a + b;
            print('Ваш ответ: $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
          break;
          case '-':
            double result = a - b;
            print('Ваш ответ: $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
          break;
          case '*':
            double result = a * b;
            print('Ваш ответ: $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
          break;
          case '/':
            if(b != 0)
            {
              double result = a / b;
              print('Ваш ответ: $result');
              print('Нажмите Enter для продолжения...');
              stdin.readLineSync();
            }
            else
            {
              print("Введено не корректное значение ");
            }
          break;
            case '~/':
            if(b != 0)
            {
              int result = a.toInt() ~/ b.toInt();
              print('Ваш ответ: $result');
              print('Нажмите Enter для продолжения...');
              stdin.readLineSync();
            }
            else
            {
              print("Введено не корректное значение ");
            }
          break;

            case '%':
            if(b != 0)
            {
              double result = a % b;
              print('Ваш ответ: $result');
              print('Нажмите Enter для продолжения...');
              stdin.readLineSync();
            }
            else
            {
              print("Введено не корректное значение ");
            }
          break;
            case '^':
            if(b != 0)
            {
              num result = pow(a, b);
              print('Ваш ответ: $result');
              print('Нажмите Enter для продолжения...');
              stdin.readLineSync();
            }
            else
            {
              print("Введено не корректное значение ");
            }
          break;
          default:
            print("Введена неизвестная операция");
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
        }


      break;
      case 2:
        print("Калькулятор сравнения чисел");

        stdout.write("Введите первое число: ");
        double? a = double.tryParse(stdin.readLineSync() ?? '');
        
        if (a == null) {
          print('Ошибка ввода первого числа!');
          break;
        }
        
        stdout.write("Введите второе число: ");
        double? b = double.tryParse(stdin.readLineSync() ?? '');
        
        if (b == null) {
          print('Ошибка ввода второго числа!');
          break;
        }

        print("\nВыберите операцию:");
        print("   Операции сравнения:");
        print("   == : Равно");
        print("   != : Не равно");
        print("   >  : Больше");
        print("   <  : Меньше");
        print("   >= : Больше или равно");
        print("   <= : Меньше или равно");
        stdout.write("Введите символ операции: ");

        String? operation = stdin.readLineSync();
        
        switch (operation)
        {
          case '==':
            bool result = a == b;
            print('\nРезультат: $a == $b = $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          case '!=':
            bool result = a != b;
            print('\nРезультат: $a != $b = $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          case '>':
            bool result = a > b;
            print('\nРезультат: $a > $b = $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          case '<':
            bool result = a < b;
            print('\nРезультат: $a < $b = $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          case '>=':
            bool result = a >= b;
            print('\nРезультат: $a >= $b = $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          case '<=':
            bool result = a <= b;
            print('\nРезультат: $a <= $b = $result');
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          default:
            print("Введена неизвестная операция");
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
        }


      break;
      case 3: 
        print("Логический калькулятор");

        print("\nВыберите логическую операцию:");
        print("   Логические операции:");
        print("   && : Логическое И");
        print("   || : Логическое ИЛИ");
        print("   !  : Логическое НЕ");
        stdout.write("Введите символ операции: ");

        String? operation = stdin.readLineSync();
        
        switch (operation)
        {
          case '&&':
            print('\nВведите первое логическое значение (true/false):');
            bool? first = bool.tryParse(stdin.readLineSync() ?? '');
            
            print('Введите второе логическое значение (true/false):');
            bool? second = bool.tryParse(stdin.readLineSync() ?? '');
            
            if (first != null && second != null) {
              bool result = first && second;
              print('\nРезультат: $first && $second = $result');
            } else {
              print('Ошибка: введите true или false');
            }
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          case '||':
            print('\nВведите первое логическое значение (true/false):');
            bool? first = bool.tryParse(stdin.readLineSync() ?? '');
            
            print('Введите второе логическое значение (true/false):');
            bool? second = bool.tryParse(stdin.readLineSync() ?? '');
            
            if (first != null && second != null) {
              bool result = first || second;
              print('\nРезультат: $first || $second = $result');
            } else {
              print('Ошибка: введите true или false');
            }
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          case '!':
            print('\nВведите логическое значение (true/false):');
            bool? value = bool.tryParse(stdin.readLineSync() ?? '');
            
            if (value != null) {
              bool result = !value;
              print('\nРезультат: !$value = $result');
            } else {
              print('Ошибка: введите true или false');
            }
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
            
          default:
            print("Введена неизвестная операция");
            print('Нажмите Enter для продолжения...');
            stdin.readLineSync();
            break;
        }
      break;
      default:
        print("Введено не корректное значение");
      break;
    }




  }



  


}
