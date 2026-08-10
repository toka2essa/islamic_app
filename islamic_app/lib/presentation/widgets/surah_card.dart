import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../domain/entities/app_entities.dart';
import '../../../core/theme/colors_theme.dart';
import '../../../core/theme/font_theme.dart';

class SurahCard extends StatelessWidget {
  final Surah surah;
  final VoidCallback onTap;

  const SurahCard({
    super.key,
    required this.surah,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Number inside an Islamic Star / Circle
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/images/mihrab_arch.jpg'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black26,
                    BlendMode.darken,
                  ),
                ),
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  surah.number.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: AppFonts.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Middle section (Name in English & verses count)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    surah.englishName,
                    style: const TextStyle(
                      fontFamily: AppFonts.sans,
                      fontSize: 15,
                      fontWeight: AppFonts.bold,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${surah.revelationType} • ${surah.numberOfAyahs} آيات',
                    style: const TextStyle(
                      fontFamily: AppFonts.sans,
                      fontSize: 12,
                      fontWeight: AppFonts.medium,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
            // Trailing section (Arabic Name)
            Text(
              surah.name.replaceAll('سُورَةُ', '').trim(), // Cleaning up standard names
              style: GoogleFonts.amiri(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }
}
