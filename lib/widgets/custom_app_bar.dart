import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:flutter/material.dart';

class PrimaryAppBar extends StatelessWidget {
  final String title;
  final bool isBackButtonVisible;

  const PrimaryAppBar({
    super.key,
    required this.title,
    this.isBackButtonVisible = true,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 40,
          bottom: 20,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (isBackButtonVisible)
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(Icons.arrow_back),
              )
            else
              const SizedBox(width: 24),
            Text(
              title,
              style: interBold.copyWith(color: AppColors.textPrimary),
            ),
            Opacity(opacity: 0, child: Icon(Icons.arrow_back)),
          ],
        ),
      ),
    );
  }
}
