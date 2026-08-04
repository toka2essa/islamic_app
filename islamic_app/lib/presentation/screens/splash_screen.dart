import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:islamic_app/app/app_pages.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/presentation/widgets/maab_logo_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    FlutterNativeSplash.remove();
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      context.go(AppPages.welcome);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.text,
      body: const SafeArea(
        child: Center(
          child: MaabLogoWidget(
            color: Colors.white,
            showTitle: true,
            title: 'أَوَّاب',
            showSubtitle: true,
            subtitle: 'نِعْمَ العَبْدُ إِنَّهُ أَوَّابٌ',
          ),
        ),
      ),
    );
  }
}
