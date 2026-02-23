import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class AboutApp extends StatelessWidget {
  static const String id = '/about_app';
  const AboutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const PrimaryAppBar(title: "About App"),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    /// App Logo & Branding
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.asset(
                                'assets/icons/pic_3-removebg-preview.png',
                                height: 100,
                                width: 100,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      height: 100,
                                      width: 100,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary.withValues(
                                          alpha: 0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Icon(
                                        Icons.cleaning_services_rounded,
                                        size: 50,
                                        color: AppColors.primary,
                                      ),
                                    ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "CleanMate",
                              style: interBold.copyWith(
                                fontSize: 24,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Version 1.0.0",
                              style: interRegular.copyWith(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    Text(
                      "About CleanMate",
                      textAlign: TextAlign.center,
                      style: interBold.copyWith(
                        fontSize: 20,
                        color: AppColors.textPrimary,
                        height: 1.5,
                      ),
                    ),

                    _buildDescription(
                      "CleanMate is a modern home cleaning booking app designed to make scheduling cleaning services simple, fast, and hassle-free.",
                    ),

                    const SizedBox(height: 10),

                    _buildDescription(
                      "With CleanMate, customers can easily browse available cleaning services, choose their preferred date and time, and manage bookings in just a few taps.",
                    ),

                    const SizedBox(height: 10),

                    _buildHeadings("What We Offer"),
                    _buildDescription(
                      "CleanMate connects you with verified home cleaning service providers. Whether you need a quick tidy-up or a deep clean, we make it simple to find the right professional for your home.",
                    ),

                    const SizedBox(height: 10),

                    _buildHeadings("How It Works"),

                    _buildDescription(
                      "Browse available cleaning services near you, choose a provider based on their rating and experience, pick your preferred date and time, and confirm your booking instantly. Track your booking status in real time — from pending to completed.",
                    ),

                    const SizedBox(height: 10),

                    _buildHeadings("Why CleanMate?"),

                    _buildDescription(
                      "We believe a clean home shouldn't be stressful to arrange. CleanMate gives you full visibility into who is coming to your home, when they are arriving, and what to expect — all from one simple app.",
                    ),
                    const SizedBox(height: 20),

                    /// Footer
                    Center(
                      child: Text(
                        "© 2026 CleanMate. All rights reserved.",
                        style: interLight.copyWith(
                          fontSize: 12,
                          color: AppColors.grey4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeadings(String title) {
    return Text(
      title,
      style: interBold.copyWith(
        fontSize: 18,
        color: AppColors.textPrimary,
        height: 1.5,
      ),
    );
  }

  Widget _buildDescription(String text) {
    return Text(
      text,
      style: interRegular.copyWith(
        fontSize: 16,
        color: AppColors.textSecondary,
        height: 1.5,
      ),
    );
  }
}
