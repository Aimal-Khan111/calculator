import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  colorScheme: ColorScheme.light(
    primary: Colors.blueAccent,
    secondary: Colors.white,
    tertiary: Colors.black
  ),
  scaffoldBackgroundColor: Colors.white,
  brightness: Brightness.light
);

final darkTheme = ThemeData(
    colorScheme: ColorScheme.dark(
        primary: Colors.yellow,
      secondary: Colors.black,
        tertiary: Colors.white
    ),
    scaffoldBackgroundColor: Colors.black,

    brightness: Brightness.dark
);
