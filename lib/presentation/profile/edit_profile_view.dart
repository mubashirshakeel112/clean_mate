import 'package:clean_mate/presentation/profile/bloc/profile_bloc.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_event.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_state.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_loader.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfileView extends StatefulWidget {
  static const String id = '/edit_profile_view';
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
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
      body: Column(
        children: [
          PrimaryAppBar(title: 'Edit Profile'),
          SizedBox(height: 20),
          Expanded(
            child: BlocConsumer<ProfileBloc, ProfileState>(
              listener: (context, state) {
                if (state.updateProfileStatus == UpdateProfileStatus.success) {
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                return ListView(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    CustomTextField(
                      hintText: 'Full Name',
                      initialValue: state.userModel.fullName,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        FullNameChanged(fullName: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Phone',
                      initialValue: state.userModel.phone,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        FullNameChanged(fullName: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'House / Flat Number',
                      initialValue: state.userModel.houseNumber,
                      keyBoardType: TextInputType.number,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        HouseNumberChanged(houseNumber: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Area',
                      initialValue: state.userModel.area,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        AreaChanged(area: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'City',
                      initialValue: state.userModel.city,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        CityChanged(city: value),
                      ),
                    ),
                    SizedBox(height: 20),
                    CustomTextField(
                      hintText: 'Zip Code',
                      initialValue: state.userModel.zipCode,
                      keyBoardType: TextInputType.number,
                      onChanged: (value) => context.read<ProfileBloc>().add(
                        ZipCodeChanged(zipCode: value),
                      ),
                    ),
                    SizedBox(height: 47),
                    state.updateProfileStatus == UpdateProfileStatus.loading
                        ? CustomLoadingButton(text: 'Updating...')
                        : PrimaryButton(
                            title: 'Update',
                            onTap: () {
                              // print(state.userModel.fullName);
                              if (state.fullName.isNotEmpty &&
                                  state.phone.isNotEmpty &&
                                  state.houseNumber.isNotEmpty &&
                                  state.area.isNotEmpty &&
                                  state.city.isNotEmpty &&
                                  state.zipCode.isNotEmpty) {
                                context.read<ProfileBloc>().add(
                                  UpdateProfile(),
                                );
                              }
                            },
                          ),
                    SizedBox(height: 20),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
