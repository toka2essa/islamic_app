import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:islamic_app/app/app_pages.dart';
import 'package:islamic_app/presentation/screens/home.dart';
import 'package:islamic_app/presentation/screens/splash_screen.dart';
import 'package:islamic_app/presentation/screens/welcom_screen.dart';
import 'package:islamic_app/presentation/screens/allah_names_screen.dart';
import 'package:islamic_app/presentation/screens/quran_screen.dart';
import 'package:islamic_app/presentation/screens/hadiths_screen.dart';
import 'package:islamic_app/presentation/screens/duas_screen.dart';
import 'package:islamic_app/presentation/screens/islamic_events_screen.dart';
import 'package:islamic_app/presentation/screens/islamic_months_screen.dart';
import 'package:islamic_app/presentation/screens/islamic_names_screen.dart';
import 'package:islamic_app/presentation/screens/zakat_guide_screen.dart';
import 'package:islamic_app/presentation/screens/sebha_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppPages.splash,
  routes: [
    GoRoute(
      path: AppPages.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppPages.welcome,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: AppPages.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppPages.allahNames,
      builder: (context, state) => const AllahNamesScreen(),
    ),
    GoRoute(
      path: AppPages.quran,
      builder: (context, state) => const QuranScreen(),
    ),
    GoRoute(
      path: AppPages.hadiths,
      builder: (context, state) => const HadithsScreen(),
    ),
    GoRoute(
      path: AppPages.duas,
      builder: (context, state) => const DuasScreen(),
    ),
    GoRoute(
      path: AppPages.islamicEvents,
      builder: (context, state) => const IslamicEventsScreen(),
    ),
    GoRoute(
      path: AppPages.islamicMonths,
      builder: (context, state) => const IslamicMonthsScreen(),
    ),
    GoRoute(
      path: AppPages.islamicNames,
      builder: (context, state) => const IslamicNamesScreen(),
    ),
    GoRoute(
      path: AppPages.zakatGuide,
      builder: (context, state) => const ZakatGuideScreen(),
    ),
    GoRoute(
      path: AppPages.sebha,
      builder: (context, state) => const SebhaScreen(),
    ),
  ],
);
