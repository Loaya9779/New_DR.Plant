import 'dart:io';

import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_constants.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class ImagePreview extends StatelessWidget {
  final File? image;

  const ImagePreview({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppDimensions.radiusXL);

    return AspectRatio(
      aspectRatio: 4 / 3,
      child: AnimatedSwitcher(
        duration: AppConstants.animationDuration,
        child: image != null
            ? Container(
                key: ValueKey(image!.path),
                decoration: BoxDecoration(
                  borderRadius: radius,
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.logoShadow,
                      blurRadius: AppDimensions.splashLogoBlur,
                      offset: Offset(0, AppDimensions.spaceXS),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: radius,
                  child: Image.file(
                    image!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              )
            : Container(
                key: const ValueKey('placeholder'),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: radius,
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.border, width: 1.5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.local_florist_rounded,
                      size: AppDimensions.splashLogoSize / 3.5,
                      color: AppColors.secondary,
                    ),
                    const SizedBox(height: AppDimensions.spaceSM),
                    Text(
                      'Add a leaf photo to start',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}