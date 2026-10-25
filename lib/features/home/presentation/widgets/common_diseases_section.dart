import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/utils/disease_text_formatter.dart';
import 'package:dr_plant/features/diseases/cubit/disease_states.dart';
import 'package:dr_plant/features/diseases/cubit/diseases_cubit.dart';
import 'package:dr_plant/features/diseases/presentation/disease_details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'disease_card.dart';
import 'home_section_header.dart';

class CommonDiseasesSection extends StatelessWidget {
  const CommonDiseasesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: 'Common Plant Diseases',
          actionText: 'See All',
          onActionTap: () {
            Navigator.pushNamed(context, '/all_diseases');
          },
        ),
        const SizedBox(height: AppDimensions.spaceSM),
        SizedBox(
          height: 250,
          child: BlocBuilder<DiseaseCubit, DiseaseState>(
            builder: (context, state) {
              if (state is DiseaseInitial || state is DiseaseLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is DiseaseError) {
                return Center(
                  child: Text(state.message, textAlign: TextAlign.center),
                );
              }

              if (state is DiseaseSuccess) {
                final diseases = state.diseases;

                if (diseases.isEmpty) {
                  return const Center(
                    child: Text('No diseases returned from API'),
                  );
                }

                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: diseases.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppDimensions.spaceSM),
                  itemBuilder: (context, index) {
                    final disease = diseases[index];

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DiseaseDetailsPage(disease: disease),
                          ),
                        );
                      },
                      child: DiseaseCard(
                        name: disease.commonName,
                        scientificName: disease.scientificName,
                        imageUrl: disease.imageUrl,
                        severity: 'high severity',
                        actionText: DiseaseTextFormatter.format(
                          disease.solution ?? 'No solution available',
                        ),
                      ),
                    );
                  },
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
