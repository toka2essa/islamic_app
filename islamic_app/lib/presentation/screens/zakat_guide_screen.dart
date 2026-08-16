import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';

class ZakatGuideScreen extends StatefulWidget {
  const ZakatGuideScreen({super.key});

  @override
  State<ZakatGuideScreen> createState() => _ZakatGuideScreenState();
}

class _ZakatGuideScreenState extends State<ZakatGuideScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AppCubit>().fetchZakatGuides();
  }

  void _showZakatCalculatorModal(BuildContext context) {
    final cashController = TextEditingController();
    final goldGramController = TextEditingController();
    final goldGramPriceController = TextEditingController(text: '3500'); // Default gold price per gram in EGP/SAR
    double totalZakat = 0.0;
    double totalWealth = 0.0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            void calculateZakat() {
              final cash = double.tryParse(cashController.text) ?? 0.0;
              final goldGrams = double.tryParse(goldGramController.text) ?? 0.0;
              final goldPrice = double.tryParse(goldGramPriceController.text) ?? 0.0;

              final goldWealth = goldGrams * goldPrice;
              totalWealth = cash + goldWealth;

              // Nisab = 85 grams of gold
              final nisabValue = 85 * goldPrice;

              if (totalWealth >= nisabValue && nisabValue > 0) {
                totalZakat = totalWealth * 0.025;
              } else {
                totalZakat = 0.0;
              }
              setModalState(() {});
            }

            return Directionality(
              textDirection: TextDirection.rtl,
              child: Container(
                padding: EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: 24,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'حاسبة الزكاة الشرعية',
                        style: TextStyle(
                          fontFamily: AppFonts.serifDisplay,
                          fontSize: 22,
                          fontWeight: AppFonts.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'احسب زكاة مالك والذهب بسهولة بناءً على نسبة 2.5% الشرعية.',
                        style: TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 13,
                          color: AppColors.secondaryText,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Cash input
                      TextField(
                        controller: cashController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'إجمالي الأموال والسيولة النقدية',
                          prefixIcon: const Icon(Icons.attach_money_rounded, color: AppColors.primary),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                          filled: true,
                          fillColor: AppColors.card,
                        ),
                        onChanged: (_) => calculateZakat(),
                      ),
                      const SizedBox(height: 14),

                      // Gold Grams input
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: goldGramController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'وزن الذهب (بالجرام)',
                                prefixIcon: const Icon(Icons.scale_rounded, color: AppColors.primary),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                                filled: true,
                                fillColor: AppColors.card,
                              ),
                              onChanged: (_) => calculateZakat(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: goldGramPriceController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'سعر جرام الذهب',
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                                filled: true,
                                fillColor: AppColors.card,
                              ),
                              onChanged: (_) => calculateZakat(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Result Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'إجمالي الثروة المحسوبة: ${totalWealth.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontFamily: AppFonts.sans,
                                fontSize: 13,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'مقدار الزكاة الواجبة: ${totalZakat.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontFamily: AppFonts.serifDisplay,
                                fontSize: 24,
                                fontWeight: AppFonts.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              totalZakat > 0 ? 'قد بلغت النصاب المستحق' : 'لم تبلغ النصاب الشرعي بعد (نصاب الذهب 85 جرام)',
                              style: TextStyle(
                                fontFamily: AppFonts.sans,
                                fontSize: 11,
                                color: totalZakat > 0 ? Colors.amberAccent : Colors.white60,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: AppColors.primary,
          icon: const Icon(Icons.calculate_rounded, color: Colors.white),
          label: const Text(
            'حساب الزكاة الان',
            style: TextStyle(
              fontFamily: AppFonts.sans,
              fontWeight: AppFonts.bold,
              color: Colors.white,
            ),
          ),
          onPressed: () => _showZakatCalculatorModal(context),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 140,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/images/home_bg.png'),
                    fit: BoxFit.cover,
                  ),
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.darkBrown,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 16,
                      right: 16,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    const Center(
                      child: Text(
                        'دليل وحاسبة الزكاة',
                        style: TextStyle(
                          fontFamily: AppFonts.serifDisplay,
                          fontSize: 28,
                          fontWeight: AppFonts.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              Expanded(
                child: BlocBuilder<AppCubit, AppState>(
                  builder: (context, state) {
                    if (state.status == AppStatus.loading && state.zakatGuides.isEmpty) {
                      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                    }

                    if (state.status == AppStatus.error && state.zakatGuides.isEmpty) {
                      return Center(child: Text('حدث خطأ: ${state.errorMessage}'));
                    }

                    if (state.zakatGuides.isEmpty) {
                      return const Center(child: Text('لا توجد بيانات متاحة حالياً'));
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      itemCount: state.zakatGuides.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        final guide = state.zakatGuides[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.02),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.monetization_on_rounded,
                                    color: AppColors.primary,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      guide.category,
                                      style: const TextStyle(
                                        fontFamily: AppFonts.sans,
                                        fontSize: 18,
                                        fontWeight: AppFonts.bold,
                                        color: AppColors.text,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      'المقدار: ${(guide.rate * 100).toStringAsFixed(1)}%',
                                      style: const TextStyle(
                                        fontFamily: AppFonts.sans,
                                        fontSize: 13,
                                        fontWeight: AppFonts.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Divider(color: Color(0xFFEEEEEE)),
                              const SizedBox(height: 12),
                              Text(
                                guide.description,
                                style: const TextStyle(
                                  fontFamily: AppFonts.sans,
                                  fontSize: 14,
                                  height: 1.6,
                                  fontWeight: AppFonts.regular,
                                  color: AppColors.secondaryText,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
