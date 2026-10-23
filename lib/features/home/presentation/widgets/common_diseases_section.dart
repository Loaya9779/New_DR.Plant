import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:flutter/material.dart';

import 'disease_card.dart';
import 'home_section_header.dart';

class CommonDiseasesSection extends StatelessWidget {
  final List<DiseaseModel> diseases;

  const CommonDiseasesSection({super.key, required this.diseases});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const HomeSectionHeader(
          title: 'Common Plant Diseases',
          actionText: 'Guide',
        ),
        const SizedBox(height: AppDimensions.spaceSM),
        SizedBox(
          height: 250,
          child: diseases.isEmpty
              ? const Center(child: Text('No diseases returned from API'))
              : ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: diseases.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppDimensions.spaceSM),
                  itemBuilder: (context, index) {
                    final disease = diseases[index];

                    return DiseaseCard(
                      onTap: () {},
                      name: disease.name,
                      scientificName: disease.scientificName,
                      imageUrl: disease.imageUrl,
                      severity: 'high severity',
                      actionText: disease.solution ?? 'No solution available',
                    );
                  },
                ),
        ),
      ],
    );
  }
}
