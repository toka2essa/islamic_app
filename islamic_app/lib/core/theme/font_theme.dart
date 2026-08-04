import 'package:flutter/material.dart';

abstract class AppFonts {
  /// خط ثمانية الأساسي (Sans) - يُستخدم لغالبية نصوص التطبيق
  static const String sans = 'ThamanyaSans';

  /// خط ثمانية للعناوين البارزة والشاشات (Serif Display)
  static const String serifDisplay = 'ThamanyaSerifDisplay';

  /// خط ثمانية للنصوص الطويلة والأذكار والكتب (Serif Text)
  static const String serifText = 'ThamanyaSerifText';

  // --- أوزان الخط الجاهزة (Font Weights) ---
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight black = FontWeight.w900;
}
