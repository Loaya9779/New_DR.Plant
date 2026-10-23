import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/services/plant_classifier.dart';
import 'diagnosis_state.dart';

class DiagnosisCubit extends Cubit<DiagnosisState> {
  DiagnosisCubit({
    PlantClassifier? classifier,
    ImagePicker? picker,
  })  : _classifier = classifier ?? PlantClassifier(),
        _picker = picker ?? ImagePicker(),
        super(const DiagnosisState());

  final PlantClassifier _classifier;
  final ImagePicker _picker;

  Future<void> loadModel() async {
    try {
      await _classifier.loadModel();

      if (isClosed) return;

      emit(
        state.copyWith(
          loading: false,
          clearError: true,
        ),
      );
    } catch (e) {
      if (isClosed) return;

      emit(
        state.copyWith(
          loading: false,
          error: 'Could not load model: $e',
        ),
      );
    }
  }

  Future<void> pickImage(ImageSource source) async {
    if (state.loading || state.predicting) return;

    try {
      final picked = await _picker.pickImage(
        source: source,
      );

      if (picked == null || isClosed) return;

      final image = File(picked.path);

      emit(
        state.copyWith(
          selectedImage: image,
          predicting: true,
          clearPrediction: true,
          clearError: true,
        ),
      );

      final result = await _classifier.predict(image);

      if (isClosed) return;

      emit(
        state.copyWith(
          predicting: false,
          prediction: result,
        ),
      );
    } catch (e) {
      if (isClosed) return;

      emit(
        state.copyWith(
          predicting: false,
          error: 'Diagnosis failed: $e',
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _classifier.dispose();
    return super.close();
  }
}