import 'package:flutter/material.dart';

import '../../../core/color_manager.dart';
import '../../../core/padding_manager.dart';
import '../../../core/utils.dart';



class SkipButton extends StatelessWidget {
  final VoidCallback onTap;

  const SkipButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: PaddingManager.p16),
        child: GestureDetector(
          onTap: onTap,
          child: const Text(
            Utils.skip,
            style: TextStyle(
              color: ColorManager.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}