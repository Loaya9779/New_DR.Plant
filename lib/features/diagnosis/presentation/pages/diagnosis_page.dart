import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../logic/cubit/diagnosis_cubit.dart';
import '../../logic/cubit/diagnosis_state.dart';
import '../widgets/diagnosis_actions.dart';
import '../widgets/diagnosis_result_card.dart';
import '../widgets/image_preview.dart';

class DiagnosisPage extends StatelessWidget {
  const DiagnosisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DiagnosisCubit()..loadModel(),
      child: const _DiagnosisView(),
    );
  }
}

class _DiagnosisView extends StatelessWidget {
  const _DiagnosisView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dr Plant'),
      ),
      body: BlocBuilder<DiagnosisCubit, DiagnosisState>(
        builder: (context, state) {
          final cubit = context.read<DiagnosisCubit>();

          return SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(
                      Icons.eco,
                      size: 64,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Plant Disease Detection',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ImagePreview(
                      image: state.selectedImage,
                    ),
                    const SizedBox(height: 20),
                    DiagnosisActions(
                      disabled: state.loading || state.predicting,
                      onGallery: () {
                        cubit.pickImage(ImageSource.gallery);
                      },
                      onCamera: () {
                        cubit.pickImage(ImageSource.camera);
                      },
                    ),
                    const SizedBox(height: 20),
                    if (state.loading || state.predicting)
                      const Center(
                        child: CircularProgressIndicator(),
                      ),
                    if (state.prediction != null)
                      DiagnosisResultCard(
                        prediction: state.prediction!,
                      ),
                    if (state.error != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        state.error!,
                        style: const TextStyle(
                          color: Colors.red,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    const Text(
                      'Diagnosis runs on this device and does not '
                      'require an internet connection.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}