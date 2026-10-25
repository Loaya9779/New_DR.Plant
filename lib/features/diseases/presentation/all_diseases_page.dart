
import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/utils/disease_text_formatter.dart';
import 'package:dr_plant/features/diseases/cubit/disease_states.dart';
import 'package:dr_plant/features/diseases/cubit/diseases_cubit.dart';
import 'package:dr_plant/features/diseases/presentation/disease_details_page.dart';
import 'package:dr_plant/features/home/presentation/widgets/disease_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllDiseasesPage extends StatelessWidget {
  const AllDiseasesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('All Plant Diseases'),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
      ),
      body: BlocBuilder<DiseaseCubit, DiseaseState>(
        builder: (context, state) {
          if (state is DiseaseInitial || state is DiseaseLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is DiseaseError) {
            return Center(
              child: Text(
                state.message,
                textAlign: TextAlign.center,
              ),
            );
          }

          if (state is DiseaseSuccess) {
            final diseases = state.diseases;

            if (diseases.isEmpty) {
              return const Center(
                child: Text('No diseases available'),
              );
            }

            return GridView.builder(
              padding: const EdgeInsets.all(AppDimensions.spaceMD),
              itemCount: diseases.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppDimensions.spaceSM,
                mainAxisSpacing: AppDimensions.spaceSM,
                childAspectRatio: 0.62,
              ),
              itemBuilder: (context, index) {
                final disease = diseases[index];

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DiseaseDetailsPage(
                          disease: disease,
                        ),
                      ),
                    );
                  },
                  child: DiseaseCard(
                    name: disease.commonName,
                    scientificName: disease.scientificName,
                    imageUrl: disease.imageUrl,
                    severity: 'Plant Disease',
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
    );
  }
}
