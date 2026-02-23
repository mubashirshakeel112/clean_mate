import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class ForgotPasswordView extends StatelessWidget {
  static const String id = 'forgot_password_view';

  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back),
              ),
              SizedBox(height: 30),
              Text('Reset your password', style: interBold.copyWith(color: AppColors.textPrimary)),
              SizedBox(height: 10),
              Text(
                'We’ll help you get back into your CleanMate account',
                style: interMedium.copyWith(color: AppColors.textSecondary),
              ),
              SizedBox(height: 30),
              CustomTextField(hintText: 'Email'),
              // SizedBox(height: 47),
              Spacer(),
              PrimaryButton(title: 'Send Email', onTap: () {}),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
