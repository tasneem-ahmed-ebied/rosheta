import 'package:flutter/material.dart';
import 'package:rosheta/core/color_manager.dart';
import 'package:rosheta/core/route_manager.dart';
import 'package:rosheta/core/utils.dart';

import '../../../core/height_manager.dart';
import '../../../core/navigation/app_navigation.dart';
import '../../../core/padding_manager.dart';
import '../widgets/abb_button.dart';
import '../widgets/intro_text_section.dart';
import '../widgets/logo_section.dart';

class LoginIntroPage extends StatelessWidget {
  const LoginIntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: PaddingManager.p30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const LogoSection(),

            SizedBox(height: HeightManager.h61),

            const IntroTextSection(),

            SizedBox(height: HeightManager.h40),

            AppButton(
              text: Utils.login,
              onTap: () {
                AppNavigation.pushNamed(context, RouteName.login);
              },
            ),

            SizedBox(height: HeightManager.h15),

            AppButton(
              text: Utils.signUp,
              isPrimary: false,
              onTap: () {
                AppNavigation.pushNamed(context, RouteName.signUp);
                },
            ),
          ],
        ),
      ),
    );
  }
}
