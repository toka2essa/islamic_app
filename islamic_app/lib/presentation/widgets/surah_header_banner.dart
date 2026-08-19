import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islamic_app/domain/entities/app_entities.dart';

class SurahHeaderBanner extends StatelessWidget {
  final Surah surah;

  const SurahHeaderBanner({
    super.key,
    required this.surah,
  });

  @override
  Widget build(BuildContext context) {
    final cleanName = surah.name.replaceAll('سُورَةُ ', '').trim();
    final bool showHeaderBismillah = surah.number != 9;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24.0),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF8B5A2B), // Light brown/gold
            Color(0xFF5C3A21), // Dark rich brown
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5C3A21).withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background subtle Quran icon
          Positioned(
            right: -25,
            bottom: -35,
            child: Opacity(
              opacity: 0.12,
              child: Image.asset(
                'assets/images/Quran.png',
                width: 220,
                color: const Color(0xFFFFE0B2), // Golden tint
              ),
            ),
          ),
          
          // Content
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16.0), // Reduced vertical padding
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Arabic Name
                Text(
                  'سُورَةُ ',
                  style: const TextStyle(
                    fontFamily: 'UthmanicHafs',
                    fontSize: 30, // Larger
                    color: Color(0xFFFDE8C4), // Soft cream/gold
                    height: 1.0,
                  ),
                ),
                
                const SizedBox(height: 12),

                // English Name
                Text(
                  surah.englishName,
                  style: const TextStyle(
                    fontSize: 24, // Larger
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                
                const SizedBox(height: 6),

                // English Translation
                Text(
                  surah.englishNameTranslation,
                  style: TextStyle(
                    fontSize: 17, // Larger
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),

                const SizedBox(height: 18),

                // Divider
                Divider(
                  color: const Color(0xFFFDE8C4).withOpacity(0.3),
                  thickness: 1.2,
                  indent: 30,
                  endIndent: 30,
                ),

                const SizedBox(height: 14),

                // Info (Revelation Type • Ayahs)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      ' •  VERSES',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.8,
                        color: const Color(0xFFFDE8C4).withOpacity(0.9),
                      ),
                    ),
                  ],
                ),

                // Bismillah
                if (showHeaderBismillah) ...[
                  const SizedBox(height: 24),
                  Text(
                    'بِسْمِ ٱللَّهِ ٱلرَّحْمَـٰنِ ٱلرَّحِيمِ',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.arefRuqaa(
                      fontSize: 34, // Larger
                      color: const Color(0xFFFDE8C4), // Soft cream/gold
                      height: 1.2,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}