import 'package:flutter/material.dart';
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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        color: const Color(
          0xFFFAF4E6,
        ), // Cream background matching HTML spec #FAF4E6
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        // 1. Top Header & Date Pill Row
                        HomeTopHeader(),
                        SizedBox(height: 12),

                        // 2. Signature Sun Arc + Overlapping Info Card + Mini Prayer Strip
                        HomePrayerHeaderCard(),
                        SizedBox(height: 24),

                        // 3. SMART BOARD Card ("لوحتك النهاردة" with dynamic state transition & daily Ayah)
                        HomeSmartBoardCard(),
                        SizedBox(height: 24),

                        // 4. Features Grid (3-Columns Grid Layout)
                        HomeGridFeatures(),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                // 5. Bottom Navigation Bar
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
