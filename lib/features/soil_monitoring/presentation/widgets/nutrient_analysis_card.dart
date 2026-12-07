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
          const Text(
            'NPK sensor not connected',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          _nutrient('Nitrogen (N)', '—', 0),
          const SizedBox(height: 20),
          _nutrient('Phosphorus (P)', '—', 0),
          const SizedBox(height: 20),
          _nutrient('Potassium (K)', '—', 0),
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

