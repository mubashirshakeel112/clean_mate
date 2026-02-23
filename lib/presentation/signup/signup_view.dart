import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/profile_setup/profile_setup_one_view.dart';
import 'package:clean_mate/presentation/signup/bloc/signup_bloc.dart';
import 'package:clean_mate/presentation/signup/bloc/signup_event.dart';
import 'package:clean_mate/presentation/signup/bloc/signup_state.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_loader.dart';
import 'package:clean_mate/widgets/custom_snackbar.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupView extends StatefulWidget {
  static const String id = '/signup_view';

  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  bool isPassword1 = true;
  bool isPassword2 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SignupBloc, SignupState>(
        listener: (context, state) {
          if (state.status == SignupStatus.success) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              ProfileSetupOneView.id,
              (route) => false,
            );
            showCustomSnackBar(
              context,
              title: 'Success',
              subtitle: 'Signup successfully',
              type: SnackBarType.success,
            );
          }
          if (state.status == SignupStatus.failure) {
            showCustomSnackBar(
              context,
              title: 'Error',
              subtitle: state.error,
              type: SnackBarType.error,
            );
          }
        },
        child: BlocBuilder<SignupBloc, SignupState>(
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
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
                    Text(
                      'Create your account',
                      style: interBold.copyWith(color: AppColors.textPrimary),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Join CleanMate to book and manage home cleaning services',
                      style: interMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.12),
                    CustomTextField(
                      hintText: 'Email',
                      keyBoardType: TextInputType.emailAddress,
                      onChanged: (value) {
                        context.read<SignupBloc>().add(
                          SignupEmailChanged(value),
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Phone',
                      keyBoardType: TextInputType.phone,
                      onChanged: (value) {
                        context.read<SignupBloc>().add(
                          SignupPhoneChanged(value),
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Password',
                      isPassword: isPassword1,
                      isSuffixIcon: true,
                      suffixIcon: isPassword1
                          ? Icons.visibility
                          : Icons.visibility_off,
                      onSuffixIconPressed: () {
                        setState(() {
                          isPassword1 = !isPassword1;
                        });
                      },
                      onChanged: (value) {
                        context.read<SignupBloc>().add(
                          SignupPasswordChanged(value),
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Confirm Password',
                      isPassword: isPassword2,
                      isSuffixIcon: true,
                      suffixIcon: isPassword2
                          ? Icons.visibility
                          : Icons.visibility_off,
                      onSuffixIconPressed: () {
                        setState(() {
                          isPassword2 = !isPassword2;
                        });
                      },
                      onChanged: (value) {
                        context.read<SignupBloc>().add(
                          SignupConfirmPasswordChanged(value),
                        );
                      },
                    ),
                    SizedBox(height: 47),
                    state.status == SignupStatus.loading
                        ? const CustomLoadingButton(text: 'Signing up...')
                        : PrimaryButton(
                            title: 'Signup',
                            onTap: () {
                              if (state.isSignupFormValid) {
                                context.read<SignupBloc>().add(
                                  SignupRequested(),
                                );
                              }
                            },
                          ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: interMedium.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Login',
                            style: interBold.copyWith(
                              fontSize: 15,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
