import 'dart:io';

import '../../data/models/plant_prediction.dart';

class DiagnosisState {
  final bool loading;
  final bool predicting;
  final File? selectedImage;
  final PlantPrediction? prediction;
  final String? error;

  const DiagnosisState({
    this.loading = true,
    this.predicting = false,
    this.selectedImage,
    this.prediction,
    this.error,
  });

  DiagnosisState copyWith({
    bool? loading,
    bool? predicting,
    File? selectedImage,
    PlantPrediction? prediction,
    String? error,
    bool clearPrediction = false,
    bool clearError = false,
  }) {
    return DiagnosisState(
      loading: loading ?? this.loading,
      predicting: predicting ?? this.predicting,
      selectedImage: selectedImage ?? this.selectedImage,
      prediction: clearPrediction
          ? null
          : prediction ?? this.prediction,
      error: clearError ? null : error ?? this.error,
    );
  }
}