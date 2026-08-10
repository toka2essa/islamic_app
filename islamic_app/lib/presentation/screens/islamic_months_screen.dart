import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';

class IslamicMonthsScreen extends StatefulWidget {
  const IslamicMonthsScreen({super.key});

  @override
  State<IslamicMonthsScreen> createState() => _IslamicMonthsScreenState();
}

class _IslamicMonthsScreenState extends State<IslamicMonthsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AppCubit>().fetchIslamicMonths();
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
                      'الشهور الهجرية',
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
                  if (state.status == AppStatus.loading && state.islamicMonths.isEmpty) {
                    return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                  }

                  if (state.status == AppStatus.error && state.islamicMonths.isEmpty) {
                    return Center(child: Text('حدث خطأ: ${state.errorMessage}'));
                  }

                  if (state.islamicMonths.isEmpty) {
                    return const Center(child: Text('لا توجد بيانات متاحة حالياً'));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    itemCount: state.islamicMonths.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final month = state.islamicMonths[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary.withValues(alpha: 0.1),
                              ),
                              child: Center(
                                child: Text(
                                  month.id.toString(),
                                  style: const TextStyle(
                                    fontFamily: AppFonts.sans,
                                    fontSize: 18,
                                    fontWeight: AppFonts.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        month.nameArabic,
                                        style: const TextStyle(
                                          fontFamily: AppFonts.sans,
                                          fontSize: 18,
                                          fontWeight: AppFonts.bold,
                                          color: AppColors.text,
                                        ),
                                      ),
                                      Text(
                                        month.nameEnglish,
                                        style: const TextStyle(
                                          fontFamily: AppFonts.sans,
                                          fontSize: 14,
                                          fontWeight: AppFonts.medium,
                                          color: AppColors.secondaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    month.description,
                                    style: const TextStyle(
                                      fontFamily: AppFonts.sans,
                                      fontSize: 13,
                                      height: 1.5,
                                      fontWeight: AppFonts.regular,
                                      color: AppColors.secondaryText,
                                    ),
                                  ),
                                ],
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
