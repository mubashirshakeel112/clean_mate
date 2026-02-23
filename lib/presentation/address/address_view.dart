import 'package:clean_mate/widgets/custom_app_bar.dart';
import 'package:clean_mate/widgets/custom_button.dart';
import 'package:clean_mate/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class AddressView extends StatelessWidget {
  static const String id = '/address_view';
  const AddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          PrimaryAppBar(title: "Address"),
          SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              children: [
                CustomTextField(hintText: 'Flat No'),
                SizedBox(height: 20),
                CustomTextField(hintText: 'Street'),
                SizedBox(height: 20),
                CustomTextField(hintText: 'City'),
                SizedBox(height: 20),
                CustomTextField(
                  hintText: 'Zip Code',
                  keyBoardType: TextInputType.number,
                ),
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
