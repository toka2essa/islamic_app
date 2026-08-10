import 'package:flutter/material.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';

class Builddotsindicator extends StatelessWidget {
  const Builddotsindicator({
    super.key,
    required this.currentIndex,
    this.itemCount = 3,
  });

  final int currentIndex;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(itemCount, (index) {
        final bool isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          height: 6,
          width: isActive ? 22 : 6,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.primary
                : AppColors.primary.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }
}
