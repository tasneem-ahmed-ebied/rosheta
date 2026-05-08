import 'dart:async';
import 'package:flutter/material.dart';
import 'package:rosheta/core/assets_manager.dart';
import 'package:rosheta/core/height_manager.dart';
import 'package:rosheta/core/route_manager.dart';

import '../../../core/color_manager.dart';
import '../../../core/navigation/app_navigation.dart';


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      AppNavigation.pushNamed(context, RouteName.onbourding);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AssetsValuesManager.logo,
              height: HeightManager.h200,
            ),


          ],
        ),
      ),
    );
  }
}