
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:flutter/material.dart';

class DiseaseInfoHeader extends StatelessWidget {
  final DiseaseModel disease;

  const DiseaseInfoHeader({
    super.key,
    required this.disease,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          disease.commonName.trim().isNotEmpty
              ? disease.commonName.trim()
              : 'Unknown Disease',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        if (disease.scientificName.trim().isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            disease.scientificName.trim(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ],
    );
  }
}
