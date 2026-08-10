import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../domain/entities/app_entities.dart';
import '../../../core/theme/colors_theme.dart';
import '../../../core/theme/font_theme.dart';

class HadithCard extends StatelessWidget {
  final Hadith hadith;
  final VoidCallback onTap;

  const HadithCard({
    super.key,
    required this.hadith,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: Status and Collection
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    hadith.status.isNotEmpty ? hadith.status : 'حديث',
                    style: const TextStyle(
                      fontFamily: AppFonts.sans,
                      fontSize: 12,
                      fontWeight: AppFonts.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                Text(
                  hadith.collection,
                  style: const TextStyle(
                    fontFamily: AppFonts.sans,
                    fontSize: 12,
                    fontWeight: AppFonts.medium,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Middle: Arabic Text (Truncated)
            Text(
              hadith.textArabic,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.justify,
              style: GoogleFonts.amiri(
                fontSize: 18,
                height: 1.8,
                color: AppColors.text,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 12),
            const Divider(color: Color(0xFFEEEEEE)),
            const SizedBox(height: 8),
            // Bottom: Narrator
            Row(
              children: [
                const Icon(
                  Icons.person_outline_rounded,
                  size: 16,
                  color: AppColors.secondaryText,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    hadith.narrator,
                    style: const TextStyle(
                      fontFamily: AppFonts.sans,
                      fontSize: 13,
                      fontWeight: AppFonts.medium,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 12,
                  color: AppColors.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
