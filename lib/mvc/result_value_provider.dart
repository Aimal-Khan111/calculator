import 'package:flutter/foundation.dart';

class ResultValueProvider extends ChangeNotifier {
  String _resultView;
  String _detailView;

  ResultValueProvider({
    required String resultView,
    required String detailView,
  })  : _resultView = resultView,
        _detailView = detailView;

  String get getResultView => _resultView;
  String get getDetailView => _detailView;

  set setResultView(String value) {
    _resultView = value;
    notifyListeners();
  }

  set setDetailView(String value) {
    _detailView = value;
    notifyListeners();
  }

  void addValue(String value) {
    if (value == 'C') {
      _detailView = '';
      _resultView = '0';
    } else if (value == '=') {
      calculate();
      return;
    } else {
      _detailView += value;
    }

    notifyListeners();
  }

  void calculate() {
    try {
      String expression = _detailView;

      if (expression.isEmpty) {
        _resultView = '0';
        notifyListeners();
        return;
      }

      // --------------------------------
      // Multiplication, Division, Modulo
      // --------------------------------

      final multiplyDivideRegex = RegExp(
        r'(-?\d+(?:\.\d+)?)(X|/|%)(-?\d+(?:\.\d+)?)',
      );

      while (multiplyDivideRegex.hasMatch(expression)) {
        final match = multiplyDivideRegex.firstMatch(expression)!;

        final first = double.parse(match.group(1)!);
        final operator = match.group(2)!;
        final second = double.parse(match.group(3)!);

        double result;

        switch (operator) {
          case 'X':
            result = first * second;
            break;

          case '/':
            if (second == 0) {
              _resultView = 'Error';
              notifyListeners();
              return;
            }

            result = first / second;
            break;

          case '%':
            if (second == 0) {
              _resultView = 'Error';
              notifyListeners();
              return;
            }

            result = first % second;
            break;

          default:
            result = 0;
        }

        expression = expression.replaceRange(
          match.start,
          match.end,
          result.toString(),
        );
      }

      // -----------------------------
      // Addition and subtraction
      // -----------------------------

      final numbers = <double>[];
      final operators = <String>[];

      final regex = RegExp(r'\d+(?:\.\d+)?|[+-]');

      final matches = regex.allMatches(expression);

      for (final match in matches) {
        final value = match.group(0)!;

        if (value == '+' || value == '-') {
          operators.add(value);
        } else {
          numbers.add(double.parse(value));
        }
      }

      if (numbers.isEmpty) {
        _resultView = 'Error';
        notifyListeners();
        return;
      }

      double result = numbers[0];

      for (int i = 0; i < operators.length; i++) {
        if (i + 1 >= numbers.length) {
          _resultView = 'Error';
          notifyListeners();
          return;
        }

        if (operators[i] == '+') {
          result += numbers[i + 1];
        } else {
          result -= numbers[i + 1];
        }
      }

      // -----------------------------
      // Remove unnecessary .0
      // -----------------------------

      if (result.isNaN || result.isInfinite) {
        _resultView = 'Error';
      } else if (result % 1 == 0) {
        _resultView = result.toInt().toString();
      } else {
        _resultView = result.toString();
      }

      notifyListeners();
    } catch (e) {
      _resultView = 'Error';
      notifyListeners();
    }
  }
}