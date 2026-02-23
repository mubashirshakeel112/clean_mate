import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// class CustomBottomNavigationBar extends StatelessWidget {
//   final List<NavbarItem> items;
//   const CustomBottomNavigationBar({super.key, required this.items});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       // height: 90,
//       padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
//       margin: EdgeInsets.only(left: 20, right: 20, bottom: 20),
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(width: 1, color: AppColors.grey3),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: items,
//       ),
//     );
//   }
// }
//
// class NavbarItem extends StatelessWidget {
//   final int index;
//   final int selectedIndex;
//   final IconData icon;
//   final String label;
//   final Function()? onTap;
//
//   const NavbarItem({
//     super.key,
//     required this.index,
//     required this.selectedIndex,
//     required this.icon,
//     required this.label,
//     this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     bool isSelected = index == selectedIndex;
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             icon,
//             size: 25,
//             color: isSelected ? AppColors.primary : AppColors.textSecondary,
//           ),
//           Text(
//             label,
//             style: interMedium.copyWith(
//               fontSize: 12,
//               color: isSelected ? AppColors.primary : AppColors.textSecondary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class CustomBottomNavigationBar extends StatelessWidget {
  final List<NavbarItem> items;
  const CustomBottomNavigationBar({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      margin: const EdgeInsets.only(left: 40, right: 40, bottom: 20),
      decoration: BoxDecoration(
        color: Color(0xffF4F3EE),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(width: 1, color: Color(0xffDDDAD3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: items,
      ),
    );
  }
}

class NavbarItem extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final String selectedIcon;
  final String unSelectedIcon;
  final String label;
  final Function()? onTap;

  const NavbarItem({
    super.key,
    required this.index,
    required this.selectedIndex,
    required this.selectedIcon,
    required this.unSelectedIcon,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = index == selectedIndex;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: 46,
        padding: EdgeInsets.symmetric(horizontal: isSelected ? 16 : 0),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: isSelected
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(selectedIcon, color: AppColors.white),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: interSemiBold.copyWith(
                      fontSize: 14,
                      color: AppColors.white,
                    ),
                  ),
                ],
              )
            : Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(width: 1.5, color: Color(0xffDDDAD3)),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    unSelectedIcon,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
      ),
    );
  }
}
