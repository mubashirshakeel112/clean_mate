import 'dart:ui';

import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/login/login_view.dart';
import 'package:clean_mate/presentation/signup/signup_view.dart';
import 'package:flutter/material.dart';

class OnboardingView extends StatefulWidget {
  static const String id = '/onboarding_view';
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "image": Strings.onboardingOne,
      "title": "Professional Home Cleaning at Your Doorstep",
      "desc":
          "Book trusted cleaning experts in just a few taps. Fast, reliable and hassle-free service.",
    },
    {
      "image": Strings.onboardingTwo,
      "title": "Verified & Experienced Cleaners",
      "desc":
          "Our trained professionals ensure safe, hygienic and high-quality cleaning every time.",
    },
    {
      "image": Strings.onboardingThree,
      "title": "Deep Clean, Regular Clean & More",
      "desc":
          "Choose from home, office, kitchen, bathroom or full deep cleaning services — all in one app.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _controller,
        itemCount: pages.length,
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
        },
        itemBuilder: (context, index) {
          final page = pages[index];

          return Stack(
            children: [
              /// Background image
              Positioned.fill(
                child: Image.asset(page["image"]!, fit: BoxFit.cover),
              ),

              /// Dark gradient overlay
              Positioned(
                top: 50,
                right: 20,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      LoginView.id,
                      (route) => false,
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(12),
                      // gradient: LinearGradient(
                      //   begin: Alignment.topCenter,
                      //   end: Alignment.bottomCenter,
                      //   colors: [
                      //     Colors.transparent,
                      //     Colors.black54,
                      //     Colors.black87,
                      //   ],
                      // ),
                    ),
                    child: Text(
                      'Skip',
                      style: interRegular.copyWith(
                        color: AppColors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ),

              /// Glass Bottom Panel
              Align(
                alignment: Alignment.bottomCenter,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                  child: Container(
                    // padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 30),
                        PaginationDots(
                          currentIndex: _currentIndex,
                          total: pages.length,
                        ),
                        const SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                            page["title"]!,
                            textAlign: TextAlign.center,
                            style: interSemiBold.copyWith(
                              color: AppColors.white,
                              fontSize: 24,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 50),
                          child: Text(
                            page["desc"]!,
                            textAlign: TextAlign.center,
                            style: interRegular.copyWith(
                              color: AppColors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(height: 34),
                        GestureDetector(
                          onTap: () {
                            if (index < pages.length - 1) {
                              _controller.nextPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                SignupView.id,
                                (route) => false,
                              );
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            margin: const EdgeInsets.symmetric(horizontal: 70),
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              color: AppColors.textPrimary,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Left Circular Icon
                                Container(
                                  height: 44,
                                  width: 44,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary, // Lime circle
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),

                                const SizedBox(width: 16),

                                // Text
                                Text(
                                  index == pages.length - 1
                                      ? "Get Started"
                                      : "Next",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(width: 16),

                                // Right double arrow
                                Padding(
                                  padding: const EdgeInsets.only(right: 10),
                                  child: Icon(
                                    Icons.keyboard_double_arrow_right,
                                    color: Colors.white70,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Padding(
                        //   padding: const EdgeInsets.symmetric(horizontal: 20),
                        //   child: PrimaryButton(
                        //     title: index == pages.length - 1
                        //         ? "Get Started"
                        //         : "Next",
                        //     bgColor: AppColors.primary,
                        //     textStyle: interSemiBold.copyWith(
                        //       color: AppColors.white,
                        //       fontSize: 16,
                        //     ),
                        //     onTap: () {
                        //       if (index < pages.length - 1) {
                        //         _controller.nextPage(
                        //           duration: const Duration(milliseconds: 300),
                        //           curve: Curves.easeInOut,
                        //         );
                        //       } else {
                        //         Navigator.pushNamedAndRemoveUntil(
                        //           context,
                        //           LoginView.id,
                        //           (route) => false,
                        //         );
                        //       }
                        //     },
                        //   ),
                        // ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class PaginationDots extends StatelessWidget {
  final int currentIndex;
  final int total;

  const PaginationDots({
    super.key,
    required this.currentIndex,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        total,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          // height: currentIndex == index ? 12 : 8,
          // width: currentIndex == index ? 12 : 8,
          decoration: BoxDecoration(
            // color: currentIndex == index
            //     ? AppColors.primary
            //     : Colors.white.withOpacity(0.4),
            shape: BoxShape.circle,
            // borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(
            currentIndex == index ? Icons.circle : Icons.circle_outlined,
            size: currentIndex == index ? 12 : 10,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
