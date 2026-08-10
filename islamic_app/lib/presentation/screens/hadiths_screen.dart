import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';
import '../widgets/hadith_card.dart';

class HadithsScreen extends StatefulWidget {
  const HadithsScreen({super.key});

  @override
  State<HadithsScreen> createState() => _HadithsScreenState();
}

class _HadithsScreenState extends State<HadithsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AppCubit>().fetchHadiths();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Beautiful Hero Header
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
                      'الحديث النبوي',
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
            
            // 2. Body List
            Expanded(
              child: BlocBuilder<AppCubit, AppState>(
                builder: (context, state) {
                  if (state.status == AppStatus.loading && state.hadiths.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    );
                  }

                  if (state.status == AppStatus.error && state.hadiths.isEmpty) {
                    return Center(
                      child: Text(
                        'حدث خطأ: ${state.errorMessage}',
                        style: const TextStyle(
                          fontFamily: AppFonts.sans,
                          color: Colors.redAccent,
                          fontWeight: AppFonts.bold,
                        ),
                      ),
                    );
                  }

                  if (state.hadiths.isEmpty) {
                    return const Center(
                      child: Text(
                        'لا توجد أحاديث متاحة حالياً',
                        style: TextStyle(
                          fontFamily: AppFonts.sans,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    );
                  }

                  // Display the list of Hadiths
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    itemCount: state.hadiths.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final hadith = state.hadiths[index];
                      return HadithCard(
                        hadith: hadith,
                        onTap: () {
                          // Show "Coming Soon" Snackbar for full hadith
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'شاشة قراءة الحديث كاملاً قريباً إن شاء الله...',
                                style: TextStyle(fontFamily: AppFonts.sans),
                              ),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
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
