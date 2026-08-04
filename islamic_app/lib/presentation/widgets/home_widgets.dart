import 'package:flutter/material.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';
import 'package:islamic_app/core/theme/font_theme.dart';
import 'package:islamic_app/presentation/widgets/buildCircularIconButton.dart';
import 'package:islamic_app/presentation/widgets/buildDotsIndicator.dart';

/// 1. Top Header Widget (Greeting, Location Chip, Notification & Search)
class HomeTopHeader extends StatelessWidget {
  const HomeTopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'أهلاً بك',
          style: TextStyle(
            fontFamily: AppFonts.serifDisplay,
            fontSize: 20,
            fontWeight: AppFonts.bold,
            color: AppColors.text,
          ),
        ),
        Row(
          children: [
            Buildcirculariconbutton(
              icon: Icons.search_rounded,
              onTap: () {},
            ),
            const SizedBox(width: 10),
            Buildcirculariconbutton(
              icon: Icons.notifications_none_rounded,
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}

/// 2. Hero Banner Widget
class HomeHeroBanner extends StatelessWidget {
  const HomeHeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.9),
            AppColors.darkBrown,
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'تعلّم في أي وقت',
                  style: TextStyle(
                    fontFamily: AppFonts.serifDisplay,
                    fontSize: 20,
                    fontWeight: AppFonts.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'اكتشف دروسًا متنوعة وأقسامًا علمية ممتعة.',
                  style: TextStyle(
                    fontFamily: AppFonts.sans,
                    fontSize: 13,
                    fontWeight: AppFonts.medium,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}

/// 3. Banner Dots Widget
class HomeBannerDots extends StatelessWidget {
  const HomeBannerDots({
    super.key,
    required this.currentIndex,
    this.itemCount = 3,
  });

  final int currentIndex;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Builddotsindicator(currentIndex: currentIndex, itemCount: itemCount);
  }
}

/// 4. Section Header Widget (Title & "عرض الكل >")
class HomeSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;

  const HomeSectionHeader({
    super.key,
    required this.title,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: AppFonts.serifDisplay,
            fontSize: 18,
            fontWeight: AppFonts.bold,
            color: AppColors.text,
          ),
        ),
        InkWell(
          onTap: onViewAll,
          child: const Row(
            children: [
              Text(
                'عرض الكل',
                style: TextStyle(
                  fontFamily: AppFonts.sans,
                  fontSize: 13,
                  fontWeight: AppFonts.medium,
                  color: AppColors.secondaryText,
                ),
              ),
              SizedBox(width: 4),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12,
                color: AppColors.secondaryText,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 4. Scientific Categories Widget
class HomeScientificCategories extends StatelessWidget {
  const HomeScientificCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {'title': 'تفسير القرآن', 'icon': Icons.menu_book_rounded},
      {'title': 'الحديث النبوي', 'icon': Icons.auto_awesome_mosaic_rounded},
      {'title': 'السيرة النبوية', 'icon': Icons.mosque_rounded},
    ];

    return Row(
      children: categories.map((cat) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 54,
                  height: 60,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/images/mihrab_arch.jpg',
                        width: 54,
                        height: 60,
                        fit: BoxFit.fill,
                        color: AppColors.primary.withValues(alpha: 0.85),
                        colorBlendMode: BlendMode.srcIn,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Icon(
                          cat['icon'] as IconData,
                          size: 22,
                          color: AppColors.card,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  cat['title'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: AppFonts.sans,
                    fontSize: 13,
                    fontWeight: AppFonts.bold,
                    color: AppColors.text,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// 5. Recorded Lessons Widget
class HomeRecordedLessons extends StatelessWidget {
  const HomeRecordedLessons({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> lessons = [
      {'title': 'شرح كتاب التوحيد', 'speaker': 'د. عبد الله الماجد'},
      {'title': 'معالم السيرة النبوية', 'speaker': 'الشيخ محمد بن علي'},
      {'title': 'قواعد التفسير الأحكام', 'speaker': 'د. صالح العصيمي'},
    ];

    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final lesson = lessons[index];
          return Container(
            width: 200,
            margin: const EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 75,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary.withValues(alpha: 0.8),
                          AppColors.darkBrown,
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.play_circle_fill_rounded,
                        color: AppColors.card,
                        size: 32,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.bookmark_border_rounded,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  right: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lesson['title']!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 13,
                          fontWeight: AppFonts.bold,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        lesson['speaker']!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 11,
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
      ),
    );
  }
}

/// 6. Bottom Navigation Bar Widget
class HomeBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int index) onItemTapped;

  const HomeBottomNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {'icon': Icons.home_rounded, 'label': 'الرئيسية'},
      {'icon': Icons.menu_book_rounded, 'label': 'الدروس'},
      {'icon': Icons.bookmark_outline_rounded, 'label': 'المحفوظات'},
      {'icon': Icons.person_outline_rounded, 'label': 'الحساب'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final bool isSelected = selectedIndex == index;
              final item = items[index];

              return InkWell(
                onTap: () => onItemTapped(index),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item['icon'] as IconData,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.secondaryText,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['label'] as String,
                        style: TextStyle(
                          fontFamily: AppFonts.sans,
                          fontSize: 11,
                          fontWeight: isSelected
                              ? AppFonts.bold
                              : AppFonts.regular,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
