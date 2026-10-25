

import 'package:dr_plant/features/home/data/model/disease_model.dart';

sealed class DiseaseState {}

class DiseaseInitial extends DiseaseState {}

class DiseaseLoading extends DiseaseState {}

class DiseaseSuccess extends DiseaseState {
  final List<DiseaseModel> diseases;
  final int currentPage;
  final int lastPage;
  final int total;

  DiseaseSuccess({
    required this.diseases,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });
}

class DiseaseError extends DiseaseState {
  final String message;

  DiseaseError(this.message);
}
