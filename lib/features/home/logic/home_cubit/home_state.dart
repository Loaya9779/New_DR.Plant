
import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:dr_plant/features/home/data/model/plant_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {
  final List<PlantModel> plants;
  final List<DiseaseModel> diseases;

  HomeLoading({
    this.plants = const [],
    this.diseases = const [],
  });
}

class HomeSuccess extends HomeState {
  final List<PlantModel> plants;
  final List<DiseaseModel> diseases;

  HomeSuccess({
    required this.plants,
    required this.diseases,
  });
}

class HomeError extends HomeState {
  final String error;
  final List<PlantModel> plants;
  final List<DiseaseModel> diseases;

  HomeError({
    required this.error,
    this.plants = const [],
    this.diseases = const [],
  });
}
