import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/features/home/data/model/plant_model.dart';
import 'package:dr_plant/features/plants/cubit/plant_cubit.dart';
import 'package:dr_plant/features/plants/cubit/plant_states.dart';
import 'package:dr_plant/features/plants/presentation/widgets/plant_details_content.dart';
import 'package:dr_plant/features/plants/presentation/widgets/plant_details_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PlantDetailsPage extends StatelessWidget {
  final PlantModel plant;

  const PlantDetailsPage({
    super.key,
    required this.plant,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PlantDetailsCubit()
        ..getPlantDetails(plant.slug),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: const Text('Plant Details'),
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.primary,
          elevation: 0,
        ),
        body: BlocBuilder<PlantDetailsCubit, PlantDetailsState>(
          builder: (context, state) {
            if (state is PlantDetailsLoading ||
                state is PlantDetailsInitial) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is PlantDetailsError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          context
                              .read<PlantDetailsCubit>()
                              .getPlantDetails(plant.slug);
                        },
                        child: const Text('Try Again'),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state is PlantDetailsSuccess) {
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  PlantDetailsHeader(plant: plant),
                  const SizedBox(height: 24),
                  PlantDetailsContent(
                    details: state.details,
                    category: plant.category,
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}