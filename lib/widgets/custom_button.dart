import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String? title;
  final Color bgColor;
  final Color textColor;
  final TextStyle? textStyle;
  final Color disabledColor;
  final Color disabledTextColor;
  final Color borderColor;
  final Function()? onTap;
  final Widget? child;
  final double width;
  final double height;
  final double borderRadius;

  const PrimaryButton({
    super.key,
    this.title,
    this.textStyle,
    this.bgColor = AppColors.primary,
    this.textColor = AppColors.background,
    this.disabledColor = AppColors.grey3,
    this.disabledTextColor = AppColors.primary,
    this.borderColor = Colors.transparent,
    required this.onTap,
    this.child,
    this.width = double.infinity,
    this.height = 70,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: height,
      minWidth: width,
      color: bgColor,
      disabledColor: disabledColor,
      elevation: 0,
      disabledTextColor: disabledTextColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: BorderSide(color: borderColor),
      ),
      onPressed: onTap,
      child: child ??
          Text(
            title ?? '',
            style: textStyle ?? interMedium.copyWith(color: textColor, fontSize: 14),
          ),
    );
  }
}
