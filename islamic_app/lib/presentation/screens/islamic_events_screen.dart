import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import '../cubit/app_cubit.dart';
import '../cubit/app_state.dart';

class IslamicEventsScreen extends StatefulWidget {
  const IslamicEventsScreen({super.key});

  @override
  State<IslamicEventsScreen> createState() => _IslamicEventsScreenState();
}

class _IslamicEventsScreenState extends State<IslamicEventsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AppCubit>().fetchIslamicEvents();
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
                      'الأحداث الإسلامية',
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
                  if (state.status == AppStatus.loading && state.islamicEvents.isEmpty) {
                    return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                  }

                  if (state.status == AppStatus.error && state.islamicEvents.isEmpty) {
                    return Center(child: Text('حدث خطأ: ${state.errorMessage}'));
                  }

                  if (state.islamicEvents.isEmpty) {
                    return const Center(child: Text('لا توجد أحداث متاحة حالياً'));
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    itemCount: state.islamicEvents.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final event = state.islamicEvents[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    event.day.toString(),
                                    style: const TextStyle(
                                      fontFamily: AppFonts.sans,
                                      fontSize: 18,
                                      fontWeight: AppFonts.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  Text(
                                    'شهر ${event.month}',
                                    style: const TextStyle(
                                      fontFamily: AppFonts.sans,
                                      fontSize: 10,
                                      fontWeight: AppFonts.medium,
                                      color: AppColors.secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    event.name,
                                    style: const TextStyle(
                                      fontFamily: AppFonts.sans,
                                      fontSize: 16,
                                      fontWeight: AppFonts.bold,
                                      color: AppColors.text,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    event.description,
                                    style: const TextStyle(
                                      fontFamily: AppFonts.sans,
                                      fontSize: 13,
                                      fontWeight: AppFonts.medium,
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
