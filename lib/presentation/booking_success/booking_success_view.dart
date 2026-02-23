import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/main/main_view.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class BookingSuccessView extends StatelessWidget {
  static const String id = 'booking_success_view';

  const BookingSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(Icons.check, size: 50, color: AppColors.white),
            ),
          ),
          SizedBox(height: 50),
          Text(
            'Your request is pending.',
            style: interBold.copyWith(
              fontSize: 18,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            'You’ll be notified soon.',
            style: interMedium.copyWith(
              fontSize: 18,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: PrimaryButton(
              onTap: () {
                Navigator.pushNamed(context, MainView.id);
              },
              title: 'Go to Bookings',
            ),
          ),
        ],
      ),
    );
  }
}
