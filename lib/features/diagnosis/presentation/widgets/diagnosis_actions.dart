import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class DiagnosisActions extends StatelessWidget {
  final bool disabled;
  final VoidCallback onGallery;
  final VoidCallback onCamera;

  const DiagnosisActions({
    super.key,
    required this.disabled,
    required this.onGallery,
    required this.onCamera,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
    );
    const minSize = Size(0, AppDimensions.buttonHeightLarge);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: disabled ? null : onCamera,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.white,
            disabledBackgroundColor: AppColors.disabled,
            minimumSize: minSize,
            shape: shape,
            textStyle: AppTextStyles.button.copyWith(fontSize: 16),
          ),
          icon: const Icon(Icons.camera_alt_rounded, size: AppDimensions.iconMD),
          label: const Text('Take a Photo'),
        ),
        const SizedBox(height: AppDimensions.spaceSM),
        OutlinedButton.icon(
          onPressed: disabled ? null : onGallery,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: BorderSide(
              color: disabled ? AppColors.disabled : AppColors.leafLight,
              width: 1.5,
            ),
            minimumSize: minSize,
            shape: shape,
            textStyle: AppTextStyles.button.copyWith(
              fontSize: 16,
              color: AppColors.primary,
            ),
          ),
          icon: const Icon(
            Icons.photo_library_rounded,
            size: AppDimensions.iconMD,
          ),
          label: const Text('Choose from Gallery'),
        ),
      ],
    );
  }
}