import 'package:flutter/material.dart';
import 'package:islamic_app/core/theme/colors_theme.dart';

class Buildcirculariconbutton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const Buildcirculariconbutton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.darkBrown,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.background.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        child: Icon(icon, size: 28, color: AppColors.background),
      ),
    );
  }
}
