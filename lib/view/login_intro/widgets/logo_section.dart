import 'package:flutter/material.dart';
import 'package:rosheta/core/assets_manager.dart';
import 'package:rosheta/core/width_manager.dart';

class LogoSection extends StatelessWidget {
  const LogoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AssetsValuesManager.logo,
      width: WidthManagers.w220,
    );
  }
}