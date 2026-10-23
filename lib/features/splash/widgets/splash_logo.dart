import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimensions.splashLogoSize,
      height: AppDimensions.splashLogoSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.logoShadow,
            blurRadius: AppDimensions.splashLogoBlur,
            spreadRadius: AppDimensions.splashLogoSpread,
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/image/app_logo.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}