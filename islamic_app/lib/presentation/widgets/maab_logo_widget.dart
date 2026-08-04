import 'package:flutter/material.dart';
import 'package:islamic_app/core/theme/font_theme.dart';

/// Minimal widget that displays the word "أَوَّاب" and the verse below it.
class MaabLogoWidget extends StatelessWidget {
  final double? size;
  final Color color;
  final bool showTitle;
  final String title;
  final bool showSubtitle;
  final String subtitle;

  const MaabLogoWidget({
    super.key,
    this.size,
    this.color = Colors.white,
    this.showTitle = true,
    this.title = 'أَوَّابٌ',
    this.showSubtitle = true,
    this.subtitle = ' [ سورة ص: 30]نِعْمَ الْعَبْدُ إِنَّهُ أَوَّابٌ ۝ ',
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final minDim = screenSize.width < screenSize.height
        ? screenSize.width
        : screenSize.height;

    final effectiveSize = size ?? (minDim * 0.52).clamp(150.0, 320.0);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showTitle)
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: effectiveSize * 0.4,
              fontWeight: FontWeight.bold,
              fontFamily: AppFonts.serifDisplay,
            ),
          ),
        if (showSubtitle) ...[
          SizedBox(height: 60),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: effectiveSize * 0.12,
              fontWeight: FontWeight.bold,
              fontFamily: AppFonts.sans,
            ),
          ),
        ],
      ],
    );
  }
}
