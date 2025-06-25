import 'package:flutter/material.dart';
import '../models/theme_model.dart';

class AppTheme {
  static ThemeData fromModel(ThemeModel model) {
    return ThemeData(
      primaryColor: model.primaryColor,
      fontFamily: model.fontFamily,
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: model.primaryColor),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: model.primaryColor,
        ),
      ),
    );
  }
}
