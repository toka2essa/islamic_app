import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SurahHeaderBanner extends StatelessWidget {
  final String surahName;
  final int surahNumber;
  final bool showBismillah;

  const SurahHeaderBanner({
    super.key,
    required this.surahName,
    required this.surahNumber,
    this.showBismillah = true,
  });

  @override
  Widget build(BuildContext context) {
    final cleanName = surahName.replaceAll('سُورَةُ', '').trim();
    // البسملة تظهر كعنوان تحت الفريم لكل السور ما عدا التوبة (لا بسملة فيها)
    final bool showHeaderBismillah = showBismillah && surahNumber != 9;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 8),
        // فريم اسم السورة بحجم كبير وعريض يملأ الصفحة
        Container(
          width: double.infinity,
          height: 75,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // صورة الفريم متمددة بعرض الصفحة بالكامل
              Positioned.fill(
                child: Image.asset(
                  'assets/images/.png',
                  fit: BoxFit.fill,
                  errorBuilder: (_, __, ___) => Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Text(
                        'سُورَةُ $cleanName',
                        style: const TextStyle(
                          fontFamily: 'UthmanHafs',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // اسم السورة بارز وواضح في منتصف الفريم
              Padding(
                padding: const EdgeInsets.only(bottom: 3.0),
                child: Text(
                  'سُورَةُ $cleanName',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'UthmanHafs',
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),

        // البسملة بخط الرقعة للسور الأخرى
        if (showHeaderBismillah)
          Padding(
            padding: const EdgeInsets.only(top: 10.0, bottom: 6.0),
            child: Text(
              'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
              textAlign: TextAlign.center,
              style: GoogleFonts.arefRuqaa(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                height: 1.2,
              ),
            ),
          ),
        const SizedBox(height: 6),
      ],
    );
  }
}
