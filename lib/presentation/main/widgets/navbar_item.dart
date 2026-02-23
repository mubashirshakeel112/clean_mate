import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:flutter/material.dart';

class NavbarItem extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final IconData icon;
  final String label;
  final Function()? onTap;

  const NavbarItem({super.key, required this.index, required this.selectedIndex, required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    bool isSelected = index == selectedIndex;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 25, color: isSelected ? AppColors.primary : AppColors.textSecondary),
          Text(label, style: interMedium.copyWith(fontSize: 12,color: isSelected ? AppColors.primary : AppColors.textSecondary)),
        ],
      ),
    );
  }
}
