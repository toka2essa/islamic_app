import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../domain/entities/app_entities.dart';
import '../../../core/theme/colors_theme.dart';
import '../../../core/theme/font_theme.dart';

class DuaCard extends StatelessWidget {
  final Dua dua;
  final VoidCallback onTap;

  const DuaCard({
    super.key,
    required this.dua,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Top: Category
            if (dua.category.isNotEmpty) ...[
              Text(
                dua.category,
                style: const TextStyle(
                  fontFamily: AppFonts.sans,
                  fontSize: 14,
                  fontWeight: AppFonts.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 16),
            ],
            // Middle: Arabic Text (Full text for Duas)
            Text(
              dua.arabic,
              textAlign: TextAlign.center,
              style: GoogleFonts.amiri(
                fontSize: 22,
                height: 1.8,
                fontWeight: FontWeight.w600,
                color: AppColors.text,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 16),
            // Bottom: Reference
            if (dua.reference.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F8F8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  dua.reference,
                  style: const TextStyle(
                    fontFamily: AppFonts.sans,
                    fontSize: 11,
                    fontWeight: AppFonts.medium,
                    color: AppColors.secondaryText,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
