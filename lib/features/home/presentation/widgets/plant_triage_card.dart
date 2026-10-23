
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';

class PlantTriageCard extends StatelessWidget {
  const PlantTriageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceMD),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(
          AppDimensions.radiusLG,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color: AppColors.primary,
                      size: AppDimensions.iconSM,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'AI Botanical Triage',
                      style: AppTextStyles.label,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Is your plant sick?',
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: 4),
                const Text(
                  "Take a photo and discover what's wrong instantly.",
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushNamed('/scan');
                  },
                  icon: const Icon(
                    Icons.camera_alt_outlined,
                    size: AppDimensions.iconSM,
                  ),
                  label: const Text('Scan Plant'),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimensions.spaceSM),
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(
                AppDimensions.radiusMD,
              ),
              child: Image.asset(
                'assets/images/plants/plant_leaves.jpg',
                height: 112,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 112,
                    color: AppColors.border,
                    child: const Icon(
                      Icons.eco,
                      color: AppColors.primary,
                      size: AppDimensions.iconLG,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
