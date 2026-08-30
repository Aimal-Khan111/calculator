import 'package:calculator/models/theme_models.dart';
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{
     ThemeData _currentTheme = lightTheme;

     ThemeData get currentTheme => _currentTheme;

     void toggleTheme(){
       _currentTheme = _currentTheme == lightTheme ? darkTheme : lightTheme;
       notifyListeners();
     }

}