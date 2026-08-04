import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:islamic_app/app/app_pages.dart';
import 'package:islamic_app/presentation/screens/home.dart';
import 'package:islamic_app/presentation/screens/splash_screen.dart';
import 'package:islamic_app/presentation/screens/welcom_screen.dart';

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
  ],
);
