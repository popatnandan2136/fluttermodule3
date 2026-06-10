import 'package:flutter/material.dart';

class AppTheme {

  static ThemeData theme = ThemeData(
    primarySwatch: Colors.purple,
    fontFamily: "Poppins",

    elevatedButtonTheme:
    ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(15),
        ),
      ),
    ),
  );
}