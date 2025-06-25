import 'package:flutter/material.dart';

class ThemeModel {
  final Color primaryColor;
  final String? fontFamily;
  final String logoUrl;

  ThemeModel({
    required this.primaryColor,
    this.fontFamily,
    required this.logoUrl,
  });

  factory ThemeModel.fromMap(Map<String, dynamic> map) {
    return ThemeModel(
      primaryColor: Color(int.parse(map['primaryColor'] ?? '0xFF2971F5')),
      fontFamily: map['fontFamily'],
      logoUrl: map['logoUrl'] ?? '',
    );
  }
}
