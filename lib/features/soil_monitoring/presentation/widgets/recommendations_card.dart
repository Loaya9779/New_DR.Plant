import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_card.dart';

class RecommendationsCard extends StatelessWidget {
  final double? moisture;

  const RecommendationsCard({super.key, this.moisture});

  String get _moistureTip {
    final m = moisture;
    if (m == null) return 'Waiting for readings from the sensor.';
    if (m < 40) return 'Soil is dry. Irrigate the plants.';
    if (m > 70) return 'Soil is too wet. Hold irrigation and check drainage.';
    return 'Moisture is suitable. Keep the regular irrigation.';
  }

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb, color: AppColors.primary),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Smart Agricultural Recommendations',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          _tip(_moistureTip),
          _tip('pH and nutrient advice needs a pH / NPK sensor.'),
        ],
      ),
    );
  }

  Widget _tip(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: AppColors.primary,
            size: 19,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

