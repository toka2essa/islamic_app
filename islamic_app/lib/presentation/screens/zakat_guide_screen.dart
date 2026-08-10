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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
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
                gradient: LinearGradient(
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
                      'دليل الزكاة',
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
                                    'المقدار: ${guide.rate}%',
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
    );
  }
}
