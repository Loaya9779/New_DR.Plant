
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';


class HomeBottomNavigation extends StatelessWidget {
  const HomeBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      height: 72,
      backgroundColor: AppColors.white,
      indicatorColor: AppColors.surface,
      selectedIndex: 0,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: const WidgetStatePropertyAll(
        AppTextStyles.label,
      ),
      onDestinationSelected: (index) {},
      destinations: const [
        NavigationDestination(
          icon: Icon(
            Icons.eco_outlined,
            size: AppDimensions.iconMD,
          ),
          selectedIcon: Icon(
            Icons.eco,
            size: AppDimensions.iconMD,
            color: AppColors.primary,
          ),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(
            Icons.camera_alt_outlined,
            size: AppDimensions.iconMD,
          ),
          selectedIcon: Icon(
            Icons.camera_alt,
            size: AppDimensions.iconMD,
            color: AppColors.primary,
          ),
          label: 'Scan',
        ),
        NavigationDestination(
          icon: Icon(
            Icons.person_outline,
            size: AppDimensions.iconMD,
          ),
          selectedIcon: Icon(
            Icons.person,
            size: AppDimensions.iconMD,
            color: AppColors.primary,
          ),
          label: 'Profile',
        ),
      ],
    );
  }
}
