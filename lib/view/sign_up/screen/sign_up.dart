import 'package:flutter/material.dart';
import 'package:rosheta/core/assets_manager.dart';
import 'package:rosheta/core/font_manager.dart';
import 'package:rosheta/core/height_manager.dart';
import 'package:rosheta/core/radius_manager.dart';
import 'package:rosheta/core/utils.dart';
import 'package:rosheta/core/width_manager.dart';

import '../../../core/color_manager.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(Utils.signUp)),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: WidthManagers.w20,
          vertical: HeightManager.h20,
        ),
        child: Column(
          children: [
            SizedBox(height: HeightManager.h30),

            Center(child: Image.asset(AssetsValuesManager.logo)),
            SizedBox(height: HeightManager.h30),
            TextField(
              decoration: InputDecoration(
                hintText: Utils.name,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(RadiusValuesManager.r12),
                ),
              ),
            ),

            SizedBox(height: HeightManager.h20),

            TextField(
              decoration: InputDecoration(
                hintText: Utils.email,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(RadiusValuesManager.r12),
                ),
              ),
            ),

            SizedBox(height: HeightManager.h20),

            TextField(
              decoration: InputDecoration(
                hintText: Utils.password,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(RadiusValuesManager.r12),
                ),
              ),
            ),

            SizedBox(height: HeightManager.h30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                minimumSize: Size(double.infinity, HeightManager.h50),
              ),
              onPressed: () {
                Dialog signin = Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(RadiusValuesManager.r12),
                  ),
                  //this right here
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
                          Utils.success,
                          style: TextStyle(fontSize: FontSizeManagers.f20),
                        ),
                        Text(Utils.successMessage),
                        Text(Utils.registered),
                        ElevatedButton(
                          onPressed: () {

                          },
                          child: Text(Utils.login),
                        ),
                      ],
                    ),
                  ),
                );
                showDialog(
                  context: context,
                  builder: (BuildContext context) => signin,
                );
              },
              child: Text(Utils.signUp),
            ),
          ],
        ),
      ),
    );
  }
}
