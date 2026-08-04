import 'package:flutter/material.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/presentation/widgets/home_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 32, 16, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const HomeTopHeader(),
                        const SizedBox(height: 16),
                        const HomeHeroBanner(),
                        const SizedBox(height: 12),
                        const Center(
                          child: HomeBannerDots(currentIndex: 0, itemCount: 3),
                        ),
                        const SizedBox(height: 24),
                        HomeSectionHeader(
                          title: 'الأقسام العلمية',
                          onViewAll: () {},
                        ),
                        const SizedBox(height: 14),
                        const HomeScientificCategories(),
                        const SizedBox(height: 28),
                        HomeSectionHeader(title: 'دروس مسجلة', onViewAll: () {}),
                        const SizedBox(height: 14),
                        const HomeRecordedLessons(),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
                HomeBottomNavigationBar(
                  selectedIndex: _selectedIndex,
                  onItemTapped: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
