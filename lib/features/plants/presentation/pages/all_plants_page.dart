import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/features/home/logic/home_cubit/home_cubit.dart';
import 'package:dr_plant/features/home/logic/home_cubit/home_state.dart';
import 'package:dr_plant/features/plants/presentation/widgets/all_plants_grid.dart';
import 'package:dr_plant/features/plants/presentation/widgets/all_plants_status.dart';
import 'package:dr_plant/features/plants/presentation/widgets/plants_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllPlantsPage extends StatefulWidget {
  const AllPlantsPage({super.key});

  @override
  State<AllPlantsPage> createState() => _AllPlantsPageState();
}

class _AllPlantsPageState extends State<AllPlantsPage> {
  final TextEditingController _searchController =
      TextEditingController();

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<HomeCubit>().getAllPlants();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('All Plants'),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            AllPlantsSearch(
              controller: _searchController,
              hasQuery: _searchQuery.isNotEmpty,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.trim().toLowerCase();
                });
              },
              onClear: _clearSearch,
            ),
            Expanded(
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  final cubit = context.read<HomeCubit>();

                  if (cubit.isLoadingAllPlants &&
                      cubit.allPlants.isEmpty) {
                    return AllPlantsStatus(
                      isLoading: true,
                      error: null,
                      hasPlants: false,
                      onRetry: cubit.getAllPlants,
                    );
                  }

                  if (cubit.allPlantsError != null &&
                      cubit.allPlants.isEmpty) {
                    return AllPlantsStatus(
                      isLoading: false,
                      error: cubit.allPlantsError,
                      hasPlants: false,
                      onRetry: cubit.getAllPlants,
                    );
                  }

                  final filteredPlants = cubit.allPlants.where(
                    (plant) {
                      return plant.name.toLowerCase().contains(
                                _searchQuery,
                              ) ||
                          plant.scientificName.toLowerCase().contains(
                                _searchQuery,
                              ) ||
                          plant.category.toLowerCase().contains(
                                _searchQuery,
                              );
                    },
                  ).toList();

                  if (filteredPlants.isEmpty) {
                    return const AllPlantsStatus(
                      isLoading: false,
                      error: null,
                      hasPlants: false,
                      onRetry: _unusedRetry,
                    );
                  }

                  return AllPlantsGrid(
                    plants: filteredPlants,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  static void _unusedRetry() {}
}