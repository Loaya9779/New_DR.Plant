import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

import '../widgets/field_info_card.dart';
import '../widgets/soil_quality_card.dart';
import '../widgets/soil_metrics_section.dart';
import '../widgets/nutrient_analysis_card.dart';
import '../widgets/recommendations_card.dart';
import '../widgets/sensor_info_card.dart';
import '../widgets/soil_action_buttons.dart';

class PlantHealthScreen extends StatelessWidget {
  final VoidCallback? onRefresh;
  final VoidCallback? onHistory;

  const PlantHealthScreen({super.key, this.onRefresh, this.onHistory});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Soil Health'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            const FieldInfoCard(),
            const SizedBox(height: 14),

            const SoilQualityCard(),
            const SizedBox(height: 14),

            const SoilMetricsSection(),
            const SizedBox(height: 14),

            const NutrientAnalysisCard(),
            const SizedBox(height: 14),

            const RecommendationsCard(),
            const SizedBox(height: 14),

            const SensorInfoCard(),
            const SizedBox(height: 14),

            SoilActionButtons(onRefresh: onRefresh, onHistory: onHistory),
          ],
        ),
      ),
    );
  }
}
