import 'package:dr_plant/features/home/data/model/plant_model.dart';
import 'package:dr_plant/features/home/presentation/widgets/plant_card.dart';
import 'package:dr_plant/features/plants/presentation/pages/plant_details_page.dart';
import 'package:flutter/material.dart';

class AllPlantsGrid extends StatelessWidget {
  final List<PlantModel> plants;

  const AllPlantsGrid({
    super.key,
    required this.plants,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: plants.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        final plant = plants[index];

        return PlantCard(
          name: plant.name,
          category: plant.category,
          imagePath: plant.imageUrl,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => PlantDetailsPage(
                  plant: plant,
                ),
              ),
            );
          },
        );
      },
    );
  }
}