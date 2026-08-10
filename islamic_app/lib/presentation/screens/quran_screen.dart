import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';
import '../widgets/surah_card.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch Surahs when screen opens (if not already fetched)
    context.read<AppCubit>().fetchSurahs();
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
                      'القرآن الكريم',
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
                  if (state.status == AppStatus.loading && state.surahs.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    );
                  }

                  if (state.status == AppStatus.error && state.surahs.isEmpty) {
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

                  if (state.surahs.isEmpty) {
                    return const Center(
                      child: Text(
                        'لا توجد سور متاحة حالياً',
                        style: TextStyle(
                          fontFamily: AppFonts.sans,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    );
                  }

                  // Display the list of Surahs
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    itemCount: state.surahs.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final surah = state.surahs[index];
                      return SurahCard(
                        surah: surah,
                        onTap: () {
                          // Show "Coming Soon" Snackbar
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'شاشة القراءة قريباً إن شاء الله...',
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
