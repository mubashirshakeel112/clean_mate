import 'package:clean_mate/presentation/main/main_view.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_bloc.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_event.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_state.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileSetupTwoView extends StatelessWidget {
  static const String id = '/profile_setup_two_view';
  const ProfileSetupTwoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state.updateProfileStatus == UpdateProfileStatus.success) {
              Navigator.pushNamed(context, MainView.id);
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                PrimaryAppBar(title: ''),
                SizedBox(height: 20),

                state.updateProfileStatus == UpdateProfileStatus.loading
                    ? const CustomLoadingButton(text: 'Loading...')
                    : PrimaryButton(
                        onTap: () {
                          context.read<ProfileBloc>().add(UpdateProfile());
                        },
                        title: 'Go to Home',
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}
