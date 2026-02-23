import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_bloc.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_event.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_state.dart';
import 'package:clean_mate/presentation/profile_setup/profile_setup_two_view.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileSetupOneView extends StatefulWidget {
  static const String id = '/profile_setup_one_view';
  const ProfileSetupOneView({super.key});

  @override
  State<ProfileSetupOneView> createState() => _ProfileSetupOneViewState();
}

class _ProfileSetupOneViewState extends State<ProfileSetupOneView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ProfileBloc>().add(FetchProfile());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              return Padding(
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
                      'Profile Setup',
                      style: interBold.copyWith(color: AppColors.textPrimary),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Tell us about your home',
                      style: interMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.12),
                    CustomTextField(
                      hintText: 'Full Name',
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        FullNameChanged(fullName: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'House / Flat Number',
                      keyBoardType: TextInputType.number,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        HouseNumberChanged(houseNumber: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Area',
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        AreaChanged(area: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'City',
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        CityChanged(city: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Zip Code',
                      keyBoardType: TextInputType.number,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        ZipCodeChanged(zipCode: value),
                      ),
                    ),
                    SizedBox(height: 47),
                    PrimaryButton(
                      title: 'Next',
                      onTap: () {
                        // print(state.userModel.fullName);
                        if (state.fullName.isNotEmpty &&
                            state.houseNumber.isNotEmpty &&
                            state.area.isNotEmpty &&
                            state.city.isNotEmpty &&
                            state.zipCode.isNotEmpty) {
                          Navigator.pushNamed(context, ProfileSetupTwoView.id);
                        }
                      },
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
