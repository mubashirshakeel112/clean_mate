import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:flutter/material.dart';

class CustomLoadingButton extends StatelessWidget {
  final String? text;
  final Color? bgColor;
  final Color? loaderColor;
  final double? height;

  const CustomLoadingButton({
    super.key,
    this.text,
    this.bgColor,
    this.loaderColor,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 70,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: bgColor ?? Colors.grey[300],
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 25,
              width: 25,
              child: CircularProgressIndicator(
                color: loaderColor ?? AppColors.primary,
              ),
            ),
            const SizedBox(width: 16),
            Text(text ?? '', style: interMedium.copyWith(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

// class PrimaryLoader extends StatelessWidget {
//   final double height;
//   final double width;

//   const PrimaryLoader({
//     super.key,
//     this.height = 100,
//     this.width = 100,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Lottie.asset(Strings.loadingLineAnim, width: width, height: height);
//   }
// }
