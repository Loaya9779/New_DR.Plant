import 'package:cached_network_image/cached_network_image.dart';
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/features/home/data/model/plant_model.dart';
import 'package:flutter/material.dart';

class PlantDetailsHeader extends StatelessWidget {
  final PlantModel plant;

  const PlantDetailsHeader({
    super.key,
    required this.plant,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = plant.imageUrl?.trim() ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 240,
            width: double.infinity,
            child: imageUrl.isNotEmpty &&
                    imageUrl.toLowerCase() != 'null'
                ? CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    placeholder: (_, __) => _imagePlaceholder(),
                    errorWidget: (_, __, ___) => _imagePlaceholder(),
                  )
                : _imagePlaceholder(),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          plant.name,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        if (plant.scientificName.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            plant.scientificName,
            style: const TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ],
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: 240,
      color: AppColors.surface,
      alignment: Alignment.center,
      child: const Icon(
        Icons.eco,
        size: 60,
        color: AppColors.primary,
      ),
    );
  }
}
