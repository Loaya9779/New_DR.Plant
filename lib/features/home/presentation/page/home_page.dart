import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:dr_plant/features/home/data/model/plant_model.dart';
import 'package:dr_plant/features/home/logic/home_cubit/home_cubit.dart';
import 'package:dr_plant/features/home/logic/home_cubit/home_state.dart';
import 'package:dr_plant/features/home/presentation/widgets/common_diseases_section.dart';
import 'package:dr_plant/features/home/presentation/widgets/home_header.dart';
import 'package:dr_plant/features/home/presentation/widgets/plant_triage_card.dart';
import 'package:dr_plant/features/home/presentation/widgets/popular_plants_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeCubit>().getHomeData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            final List<PlantModel> plants = state is HomeSuccess
                ? state.plants
                : state is HomeLoading
                    ? state.plants
                    : state is HomeError
                        ? state.plants
                        : <PlantModel>[];

            final List<DiseaseModel> diseases = state is HomeSuccess
                ? state.diseases
                : state is HomeLoading
                    ? state.diseases
                    : state is HomeError
                        ? state.diseases
                        : <DiseaseModel>[];

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeHeader(),
                  const SizedBox(height: 24),
                  PlantTriageCard(),
                  const SizedBox(height: 24),
                  PopularPlantsSection(plants: plants),
                  const SizedBox(height: 24),
                  CommonDiseasesSection(diseases: diseases),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}