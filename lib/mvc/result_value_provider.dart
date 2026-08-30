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

  void calculate() {
    try {
      String expression = _detailView;

      // First calculate X, / and %
      while (RegExp(r'[\*X/%]').hasMatch(expression)) {
        final match = RegExp(
          r'(-?\d+(?:\.\d+)?)([X/%])(-?\d+(?:\.\d+)?)',
        ).firstMatch(expression);

        if (match == null) {
          _resultView = 'Error';
          notifyListeners();
          return;
        }

        final first = double.parse(match.group(1)!);
        final operator = match.group(2)!;
        final second = double.parse(match.group(3)!);

        double result;

        if (operator == 'X') {
          result = first * second;
        } else if (operator == '/') {
          if (second == 0) {
            _resultView = 'Error';
            notifyListeners();
            return;
          }

          result = first / second;
        } else {
          if (second == 0) {
            _resultView = 'Error';
            notifyListeners();
            return;
          }

          result = first % second;
        }

        expression = expression.replaceRange(
          match.start,
          match.end,
          result.toString(),
        );
      }

      // Then calculate + and -
      final numbers = <double>[];
      final operators = <String>[];

      final regex = RegExp(r'-?\d+(?:\.\d+)?|[+-]');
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
        if (operators[i] == '+') {
          result += numbers[i + 1];
        } else if (operators[i] == '-') {
          result -= numbers[i + 1];
        }
      }

      _resultView = result % 1 == 0
          ? result.toInt().toString()
          : result.toString();

      notifyListeners();
    } catch (e) {
      _resultView = 'Error';
      notifyListeners();
    }
  }
}