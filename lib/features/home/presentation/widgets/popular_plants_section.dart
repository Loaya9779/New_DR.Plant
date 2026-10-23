import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/features/home/data/model/plant_model.dart';
import 'package:dr_plant/features/plants/presentation/pages/plant_details_page.dart';
import 'package:flutter/material.dart';

import 'home_section_header.dart';
import 'plant_card.dart';

class PopularPlantsSection extends StatelessWidget {
  final List<PlantModel> plants;
  final bool isLoading;
  final String? error;
  final VoidCallback? onRetry;
  final ValueChanged<PlantModel>? onPlantTap;

  const PopularPlantsSection({
    super.key,
    required this.plants,
    this.isLoading = false,
    this.error,
    this.onRetry,
    this.onPlantTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: 'Popular Plants',
          actionText: '${plants.length} Specimens',
          onActionTap: () {
            Navigator.pushNamed(context, '/all_plants');
          },
        ),
        const SizedBox(height: AppDimensions.spaceSM),
        if (isLoading && plants.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(AppDimensions.spaceLG),
              child: CircularProgressIndicator(),
            ),
          )
        else if (error != null && plants.isEmpty)
          Center(
            child: Column(
              children: [
                Text(error!),
                TextButton(onPressed: onRetry, child: const Text('Retry')),
              ],
            ),
          )
        else if (plants.isEmpty)
          const Center(child: Text('No plants found.'))
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: plants.length > 4 ? 4 : plants.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppDimensions.spaceSM,
              mainAxisSpacing: AppDimensions.spaceSM,
              mainAxisExtent: 192,
            ),
            itemBuilder: (context, index) {
              final plant = plants[index];

              return PlantCard(
                name: plant.name,
                category: plant.category,
                imagePath: plant.imageUrl,
                onTap: () {
                  onPlantTap?.call(plant);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlantDetailsPage(plant: plant),
                    ),
                  );
                },
              );
            },
          ),
      ],
    );
  }
}
