import 'package:flutter/foundation.dart';

class ButtonProvider extends ChangeNotifier {
  String? _pressedButton;

  String? get pressedButton => _pressedButton;

  void pressButton(String value) {
    _pressedButton = value;
    notifyListeners();
  }

  void releaseButton() {
    _pressedButton = null;
    notifyListeners();
  }
}