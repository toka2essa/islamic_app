import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/data/juz_data.dart';
import 'package:islamic_app/core/utils/arabic_numbers_extension.dart';
import 'package:islamic_app/domain/entities/app_entities.dart';
import 'package:islamic_app/presentation/cubit/app_cubit.dart';
import 'package:islamic_app/presentation/cubit/app_state.dart';
import 'package:islamic_app/presentation/widgets/ayah_end_badge.dart';
import 'package:islamic_app/presentation/widgets/surah_header_banner.dart';

class SurahDetailScreen extends StatefulWidget {
  final Surah surah;

  const SurahDetailScreen({super.key, required this.surah});

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen>
    with SingleTickerProviderStateMixin {
  double _fontSize = 20.0;
  final PageController _pageController = PageController();
  bool _showControls = true;
  late AnimationController _controlsAnimationController;

  @override
  void initState() {
    super.initState();
    context.read<AppCubit>().fetchAyahs(widget.surah.number);
    _controlsAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _controlsAnimationController.dispose();
    super.dispose();
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
      if (_showControls) {
        _controlsAnimationController.forward();
      } else {
        _controlsAnimationController.reverse();
      }
    });
  }

  List<List<Ayah>> _groupAyahsIntoPages(List<Ayah> ayahs) {
    if (ayahs.isEmpty) return [];

    final orderedAyahs = List<Ayah>.from(ayahs)
      ..sort((a, b) => a.numberInSurah.compareTo(b.numberInSurah));

    final pageNumbers = orderedAyahs.map((a) => a.page).toSet();
    if (pageNumbers.length > 1) {
      final Map<int, List<Ayah>> map = {};
      for (var a in orderedAyahs) {
        map.putIfAbsent(a.page, () => []).add(a);
      }
      final sortedKeys = map.keys.toList()..sort();
      return sortedKeys.map((k) => map[k]!).toList();
    } else {
      final List<List<Ayah>> result = [];
      const itemsPerPage = 12;
      for (var i = 0; i < orderedAyahs.length; i += itemsPerPage) {
        final end = (i + itemsPerPage < orderedAyahs.length)
            ? i + itemsPerPage
            : orderedAyahs.length;
        result.add(orderedAyahs.sublist(i, end));
      }
      return result;
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryJuz = JuzHelper.getPrimaryJuzNumber(widget.surah.number);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<AppCubit, AppState>(
          builder: (context, state) {
            if (state.status == AppStatus.loading &&
                state.currentAyahs.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.black87),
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
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black87,
                      ),
                      onPressed: () {
                        context.read<AppCubit>().fetchAyahs(
                          widget.surah.number,
                        );
                      },
                      child: const Text(
                        'إعادة المحاولة',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              );
            }

            final ayahs = state.currentAyahs;
            final pages = _groupAyahsIntoPages(ayahs);

            if (pages.isEmpty) {
              return const Center(child: Text('لا توجد آيات متاحة'));
            }

            return GestureDetector(
              onTap: _toggleControls,
              behavior: HitTestBehavior.translucent,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: pages.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, pageIndex) {
                      final pageAyahs = pages[pageIndex];
                      final pageJuzNum = pageAyahs.isNotEmpty
                          ? pageAyahs.first.juz
                          : primaryJuz;
                      final displayPageNum =
                          pageAyahs.isNotEmpty && pageAyahs.first.page > 1
                          ? pageAyahs.first.page
                          : (pageIndex + 1);

                      final isFirstPageOfSurah = pageAyahs.any(
                        (a) => a.numberInSurah == 1,
                      );

                      return _buildFullEdgeMushafPage(
                        pageAyahs: pageAyahs,
                        pageJuzNum: pageJuzNum,
                        displayPageNum: displayPageNum,
                        isFirstPageOfSurah: isFirstPageOfSurah,
                      );
                    },
                  ),
                  _buildAnimatedTopBar(),
                  _buildAnimatedBottomBar(primaryJuz),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFullEdgeMushafPage({
    required List<Ayah> pageAyahs,
    required int pageJuzNum,
    required int displayPageNum,
    required bool isFirstPageOfSurah,
  }) {
    final bool isSmallContent = pageAyahs.length <= 7;

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.white,
      child: Stack(
        children: [
          // 1. الإطار المزدوج الكامل الممتد على حواف الشاشة
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 6.0,
                vertical: 8.0,
              ),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 1.8),
                ),
                child: Container(
                  margin: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 0.8),
                  ),
                ),
              ),
            ),
          ),

          // 2. كعب المصحف الداخلي
          Positioned(
            left: 14,
            top: 12,
            bottom: 12,
            child: Container(
              width: 1.2,
              color: Colors.black.withValues(alpha: 0.15),
            ),
          ),

          // 3. محتوى الصفحة داخل SafeArea
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 10.0,
                ),
                child: Column(
                  children: [
                    // ترويسة أعلى الصفحة
                    _buildPageHeader(pageJuzNum, widget.surah.name),

                    const SizedBox(height: 4),

                    // فاصل علوي
                    Container(
                      height: 0.9,
                      color: Colors.black.withValues(alpha: 0.3),
                    ),

                    const SizedBox(height: 4),

                    // لافتة السورة والبسملة في الصفحة الأولى
                    if (isFirstPageOfSurah)
                      SurahHeaderBanner(
                        surahName: widget.surah.name,
                        surahNumber: widget.surah.number,
                        showBismillah: widget.surah.number != 1,
                      ),

                    // نص الآيات
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 2.0,
                              vertical: 6.0,
                            ),
                            child: widget.surah.number == 1
                                ? _buildFatihaAyahs(pageAyahs)
                                : SelectableText.rich(
                                    TextSpan(
                                      children: _buildAyahSpans(pageAyahs),
                                    ),
                                    textDirection: TextDirection.rtl,
                                    textAlign: isSmallContent
                                        ? TextAlign.center
                                        : TextAlign.justify,
                                  ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 4),

                    // فاصل سفلي
                    Container(
                      height: 0.9,
                      color: Colors.black.withValues(alpha: 0.3),
                    ),

                    const SizedBox(height: 4),

                    // رقم الصفحة
                    _buildPageFooter(displayPageNum),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageHeader(int juzNumber, String surahName) {
    final cleanName = surahName.replaceAll('سُورَةُ', '').trim();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'الجُزْءُ ${juzNumber.toArabicDigits()}',
            style: const TextStyle(
              fontFamily: 'UthmanHafs',
              fontSize: 14.5,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          Text(
            'سُورَةُ $cleanName',
            style: const TextStyle(
              fontFamily: 'UthmanHafs',
              fontSize: 14.5,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageFooter(int pageNum) {
    return Center(
      child: Text(
        pageNum.toArabicDigits(),
        textDirection: TextDirection.ltr,
        style: const TextStyle(
          fontFamily: 'UthmanHafs',
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  List<InlineSpan> _buildAyahSpans(List<Ayah> pageAyahs) {
    final List<InlineSpan> spans = [];

    for (final ayah in pageAyahs) {
      final text = _displayAyahText(ayah).trim();

      if (text.isEmpty) continue;

      spans.add(TextSpan(text: '$text\u200F '));

      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: AyahEndBadge(number: ayah.numberInSurah, fontSize: 20),
        ),
      );

      spans.add(const TextSpan(text: ' \u200F'));
    }

    return spans;
  }

  String _displayAyahText(Ayah ayah) {
    if (widget.surah.number == 1 ||
        widget.surah.number == 9 ||
        ayah.numberInSurah != 1) {
      return ayah.text;
    }

    final bismillahPattern = RegExp(
      r'^[\s\uFEFF\u200B-\u200F]*'
      r'ب[^\sا-يٱ-ی]*س[^\sا-يٱ-ی]*م[^\sا-يٱ-ی]*[\s\u200B-\u200F]+'
      r'[اأإآٱ][^\sا-يٱ-ی]*ل[^\sا-يٱ-ی]*ل[^\sا-يٱ-ی]*ه[^\sا-يٱ-ی]*[\s\u200B-\u200F]+'
      r'[اأإآٱ][^\sا-يٱ-ی]*ل[^\sا-يٱ-ی]*ر[^\sا-يٱ-ی]*ح[^\sا-يٱ-ی]*م[^\sا-يٱ-ی]*ن[^\sا-يٱ-ی]*[\s\u200B-\u200F]+'
      r'[اأإآٱ][^\sا-يٱ-ی]*ل[^\sا-يٱ-ی]*ر[^\sا-يٱ-ی]*ح[^\sا-يٱ-ی]*[يی][^\sا-يٱ-ی]*م[^\sا-يٱ-ی]*[\s\u200B-\u200F]*',
    );
    return ayah.text.replaceFirst(bismillahPattern, '');
  }

  Widget _buildFatihaAyahs(List<Ayah> pageAyahs) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final ayah in pageAyahs)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '${ayah.text.trim()}\u200F '),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: AyahEndBadge(
                      number: ayah.numberInSurah,
                      fontSize: _fontSize,
                    ),
                  ),
                ],
              ),
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }

  Widget _buildAnimatedTopBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: FadeTransition(
        opacity: _controlsAnimationController,
        child: Container(
          padding: const EdgeInsets.only(top: 8, bottom: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.75),
                Colors.transparent,
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Text(
                    'سُورَةُ ${widget.surah.name.replaceAll('سُورَةُ', '').trim()}',
                    style: const TextStyle(
                      fontFamily: 'UthmanHafs',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedBottomBar(int primaryJuz) {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: FadeTransition(
        opacity: _controlsAnimationController,
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove, color: Colors.white),
                  tooltip: 'تصغير الخط',
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      if (_fontSize > 16) _fontSize -= 1.0;
                    });
                  },
                ),
                Text(
                  '${_fontSize.toInt()}',
                  style: const TextStyle(
                    fontFamily: 'UthmanHafs',
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.white),
                  tooltip: 'تكبير الخط',
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      if (_fontSize < 30) _fontSize += 1.0;
                    });
                  },
                ),
                Container(
                  height: 18,
                  width: 1,
                  color: Colors.white30,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.menu_book,
                      size: 16,
                      color: Colors.white70,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'الحزب ${(primaryJuz * 2).toArabicDigits()}',
                      style: const TextStyle(
                        fontFamily: 'UthmanHafs',
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
