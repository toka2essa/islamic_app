import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:islamic_app/app/app_pages.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/presentation/widgets/maab_logo_widget.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const MaabLogoWidget(
                color: AppColors.primary,
                showTitle: true,
                title: 'أَوَّابٌ',
                showSubtitle: true,
                subtitle: '( نِعْمَ الْعَبْدُ إِنَّهُ أَوَّابٌ ۝  )',
              ),

              const SizedBox(height: 100),
              SizedBox(
                width: 260,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => context.go(AppPages.home),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.background,
                    foregroundColor: AppColors.primary,
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text(
                    "Go to Home",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
