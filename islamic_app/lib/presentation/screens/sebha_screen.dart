import 'package:flutter/material.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> with SingleTickerProviderStateMixin {
  int _counter = 0;
  int _targetCount = 33;
  int _selectedDhikrIndex = 0;
  int _totalTasbeehSession = 0;

  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  final List<String> _azkarList = const [
    'سُبْحَانَ اللَّهِ',
    'الْحَمْدُ لِلَّهِ',
    'لاَ إِلَهَ إِلاَّ اللَّهُ',
    'اللَّهُ أَكْبَرُ',
    'أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ',
    'اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّدٍ',
    'لاَ حَوْلَ وَلاَ قُوَّةَ إِلاَّ بِاللَّهِ الْعَلِيِّ الْعَظِيمِ',
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onTasbeehTap() {
    _animController.forward().then((_) => _animController.reverse());
    setState(() {
      _counter++;
      _totalTasbeehSession++;
      if (_counter >= _targetCount) {
        _counter = 0;
        // Auto cycle through azkar or notify completion
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'أحسنت! أتممت $_targetCount تسبيحة (${_azkarList[_selectedDhikrIndex]})',
              style: const TextStyle(fontFamily: AppFonts.sans),
            ),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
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
          title: const Text(
            'المسبحة الإلكترونية',
            style: TextStyle(
              fontFamily: AppFonts.serifDisplay,
              fontSize: 22,
              fontWeight: AppFonts.bold,
              color: Colors.white,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              onPressed: _resetCounter,
              tooltip: 'تصفير العداد',
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              children: [
                // 1. Selector for Dhikr
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: _selectedDhikrIndex,
                      isExpanded: true,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primary),
                      items: List.generate(_azkarList.length, (index) {
                        return DropdownMenuItem(
                          value: index,
                          child: Text(
                            _azkarList[index],
                            style: const TextStyle(
                              fontFamily: AppFonts.serifText,
                              fontSize: 17,
                              fontWeight: AppFonts.bold,
                              color: AppColors.text,
                            ),
                          ),
                        );
                      }),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _selectedDhikrIndex = val;
                            _counter = 0;
                          });
                        }
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 2. Target Count Selector Chips
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [33, 100, 1000].map((target) {
                    final isSelected = _targetCount == target;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: FilterChip(
                        selected: isSelected,
                        label: Text('$target تسبيحة'),
                        labelStyle: TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 13,
                          fontWeight: isSelected ? AppFonts.bold : AppFonts.regular,
                          color: isSelected ? Colors.white : AppColors.text,
                        ),
                        selectedColor: AppColors.primary,
                        backgroundColor: AppColors.card,
                        onSelected: (_) {
                          setState(() {
                            _targetCount = target;
                            _counter = 0;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),

                const Spacer(),

                // 3. Current Selected Dhikr Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        _azkarList[_selectedDhikrIndex],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: AppFonts.serifDisplay,
                          fontSize: 26,
                          fontWeight: AppFonts.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'إجمالي التسبيحات اليوم: $_totalTasbeehSession',
                        style: const TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 13,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // 4. Interactive Counter Circle Button
                GestureDetector(
                  onTap: _onTasbeehTap,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      width: 220,
                      height: 220,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.darkBrown],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.4),
                            blurRadius: 24,
                            spreadRadius: 4,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            top: 36,
                            child: Text(
                              '$_targetCount /',
                              style: TextStyle(
                                fontFamily: AppFonts.sans,
                                fontSize: 16,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            ),
                          ),
                          Text(
                            '$_counter',
                            style: const TextStyle(
                              fontFamily: AppFonts.serifDisplay,
                              fontSize: 64,
                              fontWeight: AppFonts.bold,
                              color: Colors.white,
                            ),
                          ),
                          const Positioned(
                            bottom: 30,
                            child: Text(
                              'اضغط للتسبيح',
                              style: TextStyle(
                                fontFamily: AppFonts.sans,
                                fontSize: 13,
                                color: Colors.white70,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
