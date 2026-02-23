import 'package:clean_mate/services/preferences_servce.dart';
import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class SupportView extends StatelessWidget {
  static const String id = '/support_view';
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          PrimaryAppBar(title: "Support"),
          SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              children: [
                CustomTextField(
                  hintText: 'Full Name',
                  initialValue: PreferencesService.getUser().fullName,
                ),
                SizedBox(height: 20),
                CustomTextField(
                  hintText: 'Email',
                  initialValue: PreferencesService.getUser().email,
                  keyBoardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 20),
                CustomTextField(hintText: 'Title'),
                SizedBox(height: 20),
                CustomTextField(hintText: 'Description', maxLines: 5),
                SizedBox(height: 47),
                PrimaryButton(title: 'Submit', onTap: () {}),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
