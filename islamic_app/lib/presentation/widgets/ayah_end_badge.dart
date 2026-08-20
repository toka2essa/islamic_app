import 'package:flutter/material.dart';
import 'package:islamic_app/core/utils/arabic_numbers_extension.dart';

class AyahEndBadge extends StatelessWidget {
  final int number;
  final double fontSize;

  const AyahEndBadge({
    super.key,
    required this.number,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    // Make the badge size proportional but larger
    final double size = fontSize * 1.8;
    return Container(
      width: size,
      height: size,
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/ayah.png'),
          fit: BoxFit.contain,
        ),
      ),
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.only(top: 2.0), // Minor adjustment for center
        child: Text(
          number.toArabicDigits(),
          style: TextStyle(
            fontFamily: 'UthmanicHafs',
            fontSize: fontSize * 0.7, // Increased from 0.45 to 0.7
            color: Colors.black,
            height: 1.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}