import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import 'package:islamic_app/domain/entities/app_entities.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';

class SurahDetailScreen extends StatefulWidget {
  final Surah surah;

  const SurahDetailScreen({super.key, required this.surah});

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  double _fontSize = 24.0;

  @override
  void initState() {
    super.initState();
    context.read<AppCubit>().fetchAyahs(widget.surah.number);
  }

  String _formatAyahNumber(int number) {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    final numberStr = number.toString();
    return numberStr.split('').map((char) => arabicDigits[int.parse(char)]).join('');
  }

  @override
  Widget build(BuildContext context) {
    final showBismillah = widget.surah.number != 9 && widget.surah.number != 1;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          centerTitle: true,
          title: Column(
            children: [
              Text(
                'سورة ${widget.surah.name}',
                style: const TextStyle(
                  fontFamily: AppFonts.serifDisplay,
                  fontSize: 22,
                  fontWeight: AppFonts.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                '${widget.surah.revelationType} • ${widget.surah.numberOfAyahs} آية',
                style: const TextStyle(
                  fontFamily: AppFonts.sans,
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.zoom_in, color: Colors.white),
              onPressed: () {
                setState(() {
                  if (_fontSize < 38) _fontSize += 2;
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.zoom_out, color: Colors.white),
              onPressed: () {
                setState(() {
                  if (_fontSize > 18) _fontSize -= 2;
                });
              },
            ),
          ],
        ),
        body: BlocBuilder<AppCubit, AppState>(
          builder: (context, state) {
            if (state.status == AppStatus.loading && state.currentAyahs.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: AppColors.primary),
                    SizedBox(height: 16),
                    Text(
                      'جاري تحميل آيات السورة الكريمة...',
                      style: TextStyle(
                        fontFamily: AppFonts.sans,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (state.status == AppStatus.error && state.currentAyahs.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'حدث خطأ في تحميل الآيات: ${state.errorMessage}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: AppFonts.sans,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                      ),
                      onPressed: () {
                        context.read<AppCubit>().fetchAyahs(widget.surah.number);
                      },
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              );
            }

            final ayahs = state.currentAyahs;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Bismillah Header
                  if (showBismillah)
                    Container(
                      margin: const EdgeInsets.only(bottom: 24),
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                      ),
                      child: const Text(
                        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: AppFonts.serifDisplay,
                          fontSize: 24,
                          fontWeight: AppFonts.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),

                  // Continuous Mushaf Reader View
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: SelectableText.rich(
                        TextSpan(
                          children: ayahs.map((ayah) {
                            return TextSpan(
                              children: [
                                TextSpan(
                                  text: '${ayah.text} ',
                                  style: TextStyle(
                                    fontFamily: AppFonts.serifText,
                                    fontSize: _fontSize,
                                    height: 2.2,
                                    color: AppColors.text,
                                  ),
                                ),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 6),
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.primary.withValues(alpha: 0.6),
                                        width: 1.5,
                                      ),
                                      color: AppColors.card,
                                    ),
                                    child: Text(
                                      _formatAyahNumber(ayah.numberInSurah),
                                      style: TextStyle(
                                        fontFamily: AppFonts.sans,
                                        fontSize: (_fontSize * 0.55).clamp(12.0, 20.0),
                                        fontWeight: AppFonts.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
