import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_litert/flutter_litert.dart';
import 'package:image/image.dart' as img;

import '../models/plant_prediction.dart';

class PlantClassifier {
  Interpreter? _interpreter;
  List<String> _classNames = [];

  Future<void> loadModel() async {
    _interpreter?.close();
    _interpreter = null;

    final interpreter = await Interpreter.fromAsset(
      'assets/model/drplant_model.tflite',
    );

    try {
      final jsonString = await rootBundle.loadString(
        'assets/model/class_names.json',
      );

      final decodedClasses = jsonDecode(jsonString);

      if (decodedClasses is! List ||
          decodedClasses.any((item) => item is! String)) {
        throw const FormatException(
          'class_names.json must contain a list of strings.',
        );
      }

      final classNames = List<String>.from(decodedClasses);

      final inputShape = interpreter.getInputTensor(0).shape;
      final outputShape = interpreter.getOutputTensor(0).shape;

      if (inputShape.length != 4 ||
          inputShape[0] != 1 ||
          inputShape[1] != 320 ||
          inputShape[2] != 320 ||
          inputShape[3] != 3) {
        throw StateError(
          'Unexpected model input shape: $inputShape',
        );
      }

      if (classNames.isEmpty ||
          outputShape.isEmpty ||
          outputShape.last != classNames.length) {
        throw StateError(
          'Output shape does not match class names: '
          '$outputShape, classes: ${classNames.length}',
        );
      }

      _classNames = classNames;
      _interpreter = interpreter;
    } catch (_) {
      interpreter.close();
      rethrow;
    }
  }

  Future<PlantPrediction> predict(File file) async {
    final interpreter = _interpreter;

    if (interpreter == null) {
      throw StateError('Call loadModel() first.');
    }

    final bytes = await file.readAsBytes();
    final decoded = img.decodeImage(bytes);

    if (decoded == null) {
      throw const FormatException('Invalid image file.');
    }

    final resized = img.copyResize(
      decoded,
      width: 320,
      height: 320,
    );

    final input = [
      List.generate(
        320,
        (y) => List.generate(
          320,
          (x) {
            final pixel = resized.getPixel(x, y);

            return [
              pixel.r.toDouble() / 127.5 - 1.0,
              pixel.g.toDouble() / 127.5 - 1.0,
              pixel.b.toDouble() / 127.5 - 1.0,
            ];
          },
        ),
      ),
    ];

    final output = [
      List<double>.filled(_classNames.length, 0.0),
    ];

    interpreter.run(input, output);

    final probabilities = output[0];

    var bestIndex = 0;

    for (var i = 1; i < probabilities.length; i++) {
      if (probabilities[i] > probabilities[bestIndex]) {
        bestIndex = i;
      }
    }

    return PlantPrediction(
      className: _classNames[bestIndex],
      confidence: probabilities[bestIndex] * 100.0,
    );
  }

  void dispose() {
    _interpreter?.close();
    _interpreter = null;
  }
}