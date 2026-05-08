import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:rosheta/core/route_manager.dart';

import '../../../core/color_manager.dart';
import '../../../core/font_manager.dart';
import '../../../core/height_manager.dart';
import '../../../core/padding_manager.dart';
import '../../../core/utils.dart';
import '../widget/create_password_button.dart';
import '../widget/text_form_field_for_password.dart';

class CreateNewPasswordPage extends StatefulWidget {
  const CreateNewPasswordPage({super.key});

  @override
  State<CreateNewPasswordPage> createState() => _CreateNewPasswordPageState();
}

class _CreateNewPasswordPageState extends State<CreateNewPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: PaddingManager.p38,
            horizontal: PaddingManager.p24,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Back Icon
                Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, RouteName.login.routeName);
                    },
                    child: Icon(
                      CupertinoIcons.back,
                      size: 24,
                      color: ColorManager.blackText,
                    ),
                  ),
                ),

                SizedBox(height: HeightManager.h25),

                /// Title
                Text(
                  Utils.createNewPassword,
                  style: TextStyle(
                    color: ColorManager.blackText,
                    fontSize: FontSizeManagers.f24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: HeightManager.h8),

                /// Subtitle
                Text(
                  Utils.messageForCreateNewPassword,
                  style: TextStyle(
                    color: ColorManager.grey2,
                    fontSize: FontSizeManagers.f16,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: HeightManager.h25),

                /// PASSWORD
                TextFormFieldForPassword(),
                SizedBox(height: HeightManager.h20),

                TextFormFieldForPassword(
                  isConfirmPassword: true,
                ),

                SizedBox(height: HeightManager.h30),
                /// SIGN IN BUTTON
                CreatePasswordButton(formKey: _formKey),

                SizedBox(height: HeightManager.h15),


              ],
            ),
          ),
        ),
      ),
    );
  }
}