
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_card.dart';

class NutrientAnalysisCard extends StatelessWidget {
  const NutrientAnalysisCard({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Soil Nutrient Analysis',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _nutrient('Nitrogen (N)', 'Medium', 0.72),
          const SizedBox(height: 20),
          _nutrient('Phosphorus (P)', 'Good', 0.65),
          const SizedBox(height: 20),
          _nutrient('Potassium (K)', 'Excellent', 0.82),
        ],
      ),
    );
  }

  Widget _nutrient(String title, String status, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            Text(
              status,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 9,
            backgroundColor: AppColors.surface,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
