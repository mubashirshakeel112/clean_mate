import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/presentation/address/address_view.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_bloc.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_event.dart';
import 'package:clean_mate/presentation/profile/bloc/profile_state.dart';
import 'package:clean_mate/presentation/login/login_view.dart';
import 'package:clean_mate/presentation/profile/edit_profile_view.dart';
import 'package:clean_mate/presentation/support/support_view.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:clean_mate/widgets/custom_snackbar.dart';
import 'package:clean_mate/presentation/about/about_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ProfileView extends StatefulWidget {
  static const String id = '/profile_view';

  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ProfileBloc>().add(const FetchProfile());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.logoutStatus == LogoutStatus.success) {
            Navigator.pushReplacementNamed(context, LoginView.id);
            showCustomSnackBar(
              context,
              title: 'Success',
              subtitle: 'Logged out successfully',
              type: SnackBarType.success,
            );
          }
        },
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PrimaryAppBar(title: "My Profile", isBackButtonVisible: false),
                SizedBox(height: 20),

                /// Profile Card
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 35,
                              backgroundColor: AppColors.primary.withValues(
                                alpha: 0.15,
                              ),
                              child: Text(
                                state.userModel.fullName?[0] ?? '',
                                style: interBold.copyWith(
                                  fontSize: 24,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  state.userModel.fullName ?? '',
                                  style: interBold.copyWith(
                                    fontSize: 18,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  state.userModel.email ?? '',
                                  style: interRegular.copyWith(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        SizedBox(height: 50),

                        _buildProfileOption(
                          icon: Strings.editFilled,
                          title: "Edit Profile",
                          onTap: () {
                            Navigator.pushNamed(context, EditProfileView.id);
                          },
                        ),
                        Divider(height: 5),
                        _buildProfileOption(
                          icon: Strings.infoOutlined,
                          title: "About App",
                          onTap: () {
                            Navigator.pushNamed(context, AboutApp.id);
                          },
                        ),
                        Divider(height: 5),
                        _buildProfileOption(
                          icon: Strings.locationFilled,
                          title: "Saved Address",
                          onTap: () {
                            Navigator.pushNamed(context, AddressView.id);
                          },
                        ),
                        Divider(height: 5),
                        _buildProfileOption(
                          icon: Strings.questionOutlined,
                          title: "Help & Support",
                          onTap: () {
                            Navigator.pushNamed(context, SupportView.id);
                          },
                        ),
                        Divider(height: 5),
                        state.logoutStatus == LogoutStatus.loading
                            ? Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: AppColors.primary,
                                        strokeWidth: 2.5,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      "Logging out...",
                                      style: interRegular.copyWith(
                                        fontSize: 16,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : _buildProfileOption(
                                icon: Strings.signOutFilled,
                                title: "Logout",
                                onTap: () {
                                  context.read<ProfileBloc>().add(Logout());
                                },
                                isLast: true,
                              ),
                        const SizedBox(height: 40),

                        /// Logout Button
                        // state.logoutStatus == LogoutStatus.loading
                        //     ? const CustomLoadingButton(text: 'Logging out...')
                        //     : PrimaryButton(
                        //         onTap: () {
                        //           // print(state.userModel.id);
                        //           context.read<ProfileBloc>().add(Logout());
                        //         },
                        //         title: 'Logout',
                        //       ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required String icon,
    required String title,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: isLast
                    ? AppColors.error.withValues(alpha: 0.2)
                    : AppColors.primary.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                icon,
                color: isLast ? AppColors.error : AppColors.primary,
                width: 16,
                height: 16,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: interRegular.copyWith(
                fontSize: 16,
                color: isLast ? AppColors.error : AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            if (!isLast)
              Icon(
                Icons.arrow_forward_ios,
                color: AppColors.textPrimary,
                size: 16,
              ),
          ],
        ),
      ),
    );
  }
}
