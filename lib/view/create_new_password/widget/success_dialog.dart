import 'package:flutter/material.dart';
import 'package:rosheta/core/route_manager.dart';

import '../../../core/color_manager.dart';
import '../../../core/font_manager.dart';
import '../../../core/height_manager.dart';
import '../../../core/padding_manager.dart';
import '../../../core/radius_manager.dart';
import '../../../core/utils.dart';
import '../../../core/width_manager.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(RadiusValuesManager.r12),
      ),
      backgroundColor: Colors.white,
      child: SizedBox(
        height: HeightManager.h300,
        width: WidthManagers.w300,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: WidthManagers.w80,
              height:HeightManager.h80,
              decoration: const BoxDecoration(
                color: Color(0xFFEEF2F5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                size: 44,
                color: ColorManager.primary,
              ),
            ),

            SizedBox(height: HeightManager.h20),

            // Title
            Text(
              Utils.success,
              style: TextStyle(
                fontSize: FontSizeManagers.f20,
                fontWeight: FontWeight.bold,
                color: ColorManager.blackText,
                fontFamily: FontsManagers.interMedium,
              ),
            ),

            SizedBox(height: HeightManager.h8),

            // Description
            Padding(
              padding: EdgeInsets.symmetric(horizontal: HorizontalPaddingManager.p24),
              child: Text(
                Utils.youHaveSuccessfullyResetYourPassword,
                textAlign: TextAlign.center,
                style:  TextStyle(
                  fontSize:FontSizeManagers.f14,
                  color: Colors.black54,
                ),
              ),
            ),

            SizedBox(height: HeightManager.h25),

            // Login Button
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: HorizontalPaddingManager.p24),
              child: SizedBox(
                width: double.infinity,
                height: HeightManager.h46,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, RouteName.login.routeName);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(RadiusValuesManager.r30),
                    ),
                    elevation: 0,
                  ),
                  child:  Text(
                    Utils.login,
                    style: TextStyle(
                      fontSize: FontSizeManagers.f16,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}