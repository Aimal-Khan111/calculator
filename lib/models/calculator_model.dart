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
    if (_detailView.contains('+')) {
      final numbers = _detailView.split('+');

      final num1 = double.parse(numbers[0]);
      final num2 = double.parse(numbers[1]);

      _resultView = (num1 + num2).toString();
    } else if (_detailView.contains('-')) {
      final numbers = _detailView.split('-');

      final num1 = double.parse(numbers[0]);
      final num2 = double.parse(numbers[1]);

      _resultView = (num1 - num2).toString();
    } else if (_detailView.contains('X')) {
      final numbers = _detailView.split('X');

      final num1 = double.parse(numbers[0]);
      final num2 = double.parse(numbers[1]);

      _resultView = (num1 * num2).toString();
    } else if (_detailView.contains('/')) {
      final numbers = _detailView.split('/');

      final num1 = double.parse(numbers[0]);
      final num2 = double.parse(numbers[1]);

      _resultView = (num1 / num2).toString();
    }

    notifyListeners();
  }
}