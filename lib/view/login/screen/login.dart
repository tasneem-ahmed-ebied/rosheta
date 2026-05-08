import 'package:flutter/material.dart';
import 'package:rosheta/core/assets_manager.dart';
import 'package:rosheta/core/color_manager.dart';
import 'package:rosheta/core/font_manager.dart';
import 'package:rosheta/core/radius_manager.dart';
import 'package:rosheta/core/width_manager.dart';
import 'package:rosheta/view/sign_up/screen/sign_up.dart';
import '../../../core/height_manager.dart';

import '../../../core/navigation/app_navigation.dart';
import '../../../core/route_manager.dart';
import '../../../core/utils.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: WidthManagers.w20,
            vertical: HeightManager.h20,
          ),
          child: Column(
            children: [
              SizedBox(height: HeightManager.h80),
              Text(
                Utils.login,
                style: TextStyle(
                  fontSize: FontSizeManagers.f28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: HeightManager.h30),

              Center(child: Image.asset(AssetsValuesManager.logo)),
              SizedBox(height: HeightManager.h30),
              SizedBox(height: HeightManager.h40),
              TextField(
                decoration: InputDecoration(
                  hintText: Utils.email,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      RadiusValuesManager.r12,
                    ),
                  ),
                ),
              ),
              SizedBox(height: HeightManager.h20),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: Utils.password,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      RadiusValuesManager.r12,
                    ),
                  ),
                ),
              ),
              SizedBox(height: HeightManager.h30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  Dialog login = Dialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        RadiusValuesManager.r12,
                      ),
                    ),
                    child: Container(
                      height: HeightManager.h300,
                      width: WidthManagers.w300,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: FontSizeManagers.f100,
                            color: ColorManager.green,
                          ),
                          Text(
                            Utils.welcomeBack,
                            style: TextStyle(fontSize: FontSizeManagers.f20),
                          ),
                          Text(Utils.welcomeMessage),
                          Text(Utils.intoRoshetaApp),
                          ElevatedButton(
                            onPressed: () {},
                            child: Text(Utils.goToHome),
                          ),
                        ],
                      ),
                    ),
                  );
                  showDialog(
                    context: context,
                    builder: (BuildContext context) => login,
                  );
                },
                child: Text(Utils.login),
              ),
              SizedBox(height: HeightManager.h20),
              TextButton(
                onPressed: () {
                  AppNavigation.pushNamed(context, RouteName.signUp);
                },
                child: const Text("SignIn"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
