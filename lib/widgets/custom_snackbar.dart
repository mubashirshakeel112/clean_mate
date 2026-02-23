import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:flutter/material.dart';

enum SnackBarType { success, error, info }

void showCustomSnackBar(
  BuildContext context, {
  required String title,
  required String subtitle,
  SnackBarType type = SnackBarType.info,
  IconData? icon,
  Duration duration = const Duration(seconds: 3),
}) {
  final config = _snackBarConfig(type, icon);

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: config.iconBgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(config.icon, color: config.accentColor, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: interSemiBold.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: interRegular.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
              child: const Icon(Icons.close, color: AppColors.grey2, size: 18),
            ),
          ],
        ),
        backgroundColor: AppColors.white,
        behavior: SnackBarBehavior.floating,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: config.accentColor.withValues(alpha: 0.3)),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        duration: duration,
        dismissDirection: DismissDirection.horizontal,
      ),
    );
}

class _SnackBarConfig {
  final IconData icon;
  final Color accentColor;
  final Color iconBgColor;

  const _SnackBarConfig({
    required this.icon,
    required this.accentColor,
    required this.iconBgColor,
  });
}

_SnackBarConfig _snackBarConfig(SnackBarType type, IconData? customIcon) {
  switch (type) {
    case SnackBarType.success:
      return _SnackBarConfig(
        icon: customIcon ?? Icons.check_circle_rounded,
        accentColor: AppColors.success,
        iconBgColor: AppColors.success.withValues(alpha: 0.12),
      );
    case SnackBarType.error:
      return _SnackBarConfig(
        icon: customIcon ?? Icons.error_rounded,
        accentColor: AppColors.error,
        iconBgColor: AppColors.error.withValues(alpha: 0.12),
      );
    case SnackBarType.info:
      return _SnackBarConfig(
        icon: customIcon ?? Icons.info_rounded,
        accentColor: AppColors.primary,
        iconBgColor: AppColors.primary.withValues(alpha: 0.12),
      );
  }
}
