import 'package:flutter/material.dart';

ThemeData dark = ThemeData(
  fontFamily: 'Poppins',
  primaryColor: Color(0xFF000000),
  secondaryHeaderColor: Color(0xFF009f67),
  disabledColor: Color(0xffF2F2F2),
  backgroundColor: Color(0xFF343636),
  errorColor: Color(0xFFdd3135),
  brightness: Brightness.dark,
  hintColor: Color(0xFFffffff),
  dividerColor: Color(0xffF8F8F8),
  cardColor: Color(0xFFffffff),
  colorScheme: ColorScheme.dark(primary: Color(0xFFF91818), secondary: Color(0xFFF91818)),
  textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(primary: Color(0xFFF91818))),
);
