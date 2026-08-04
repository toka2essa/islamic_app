import 'package:flutter/material.dart';

abstract class AppColors {
  /// اللون الأساسي (#8B6B4F)
  static const Color primary = Color(0xFF8B6B4F);

  /// الخلفية (#F7F3EE)
  static const Color background = Color(0xFFF7F3EE);

  /// البطاقات (#EFE6DA)
  static const Color card = Color(0xFFEFE6DA);

  /// النص (#3E2F25)
  static const Color text = Color(0xFF3E2F25);

  /// النص الثانوي (#8A7A6A)
  static const Color secondaryText = Color(0xFF8A7A6A);

  /// بني غامق (#5A402D)
  static const Color darkBrown = Color(0xFF5A402D);

  /// تدريج ألوان الخلفية (بدرجة بني أعمق وأوضح)
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      background,  // (#F7F3EE)
      card,        // (#EFE6DA)
      primary,     // (#8B6B4F)
      darkBrown,   // (#5A402D) بني أغمق وأوضح
    ],
    stops: [0.0, 0.3, 0.7, 1.0],
  );
}
