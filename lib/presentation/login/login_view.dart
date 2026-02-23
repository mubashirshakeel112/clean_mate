import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/main/main_view.dart';
import 'package:clean_mate/presentation/forgot/forgot_password_view.dart';
import 'package:clean_mate/presentation/login/bloc/login_bloc.dart';
import 'package:clean_mate/presentation/login/bloc/login_event.dart';
import 'package:clean_mate/presentation/login/bloc/login_state.dart';
import 'package:clean_mate/presentation/signup/signup_view.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_loader.dart';
import 'package:clean_mate/widgets/custom_snackbar.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatefulWidget {
  static const String id = '/login_view';

  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool isPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            // final role = PreferencesService.getRole();
            if (state.status == LoginStatus.success) {
              // if (role == 'customer') {
              Navigator.pushReplacementNamed(context, MainView.id);
              // } else if (role == 'provider') {
              //   Navigator.pushReplacementNamed(context, SellerMainView.id);
              // }
              showCustomSnackBar(
                context,
                title: 'Success',
                subtitle: 'Login Successful',
              );
            } else if (state.status == LoginStatus.failure) {
              showCustomSnackBar(
                context,
                title: 'Error',
                subtitle: state.error,
              );
            }
          },
          child: BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              return SingleChildScrollView(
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
                      'Welcome back 👋',
                      style: interBold.copyWith(color: AppColors.textPrimary),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Continue with CleanMate to manage your bookings and services',
                      style: interMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                    CustomTextField(
                      hintText: 'Email',
                      keyBoardType: TextInputType.emailAddress,
                      onChanged: (value) {
                        context.read<LoginBloc>().add(
                          LoginEmailChanged(email: value),
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Password',
                      isPassword: isPassword,
                      isSuffixIcon: true,
                      suffixIcon: isPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                      onSuffixIconPressed: () {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      },
                      onChanged: (value) {
                        context.read<LoginBloc>().add(
                          LoginPasswordChanged(password: value),
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, ForgotPasswordView.id);
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(color: AppColors.primary),
                        ),
                      ),
                    ),
                    SizedBox(height: 47),
                    state.status == LoginStatus.loading
                        ? const CustomLoadingButton(text: 'Logging in...')
                        : PrimaryButton(
                            title: 'Login',
                            onTap: () {
                              if (state.isFormValid) {
                                context.read<LoginBloc>().add(const Login());
                              }
                            },
                          ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don’t have an account? ',
                          style: interMedium.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, SignupView.id);
                          },
                          child: Text(
                            'Signup',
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
              );
            },
          ),
        ),
      ),
    );
  }
}
