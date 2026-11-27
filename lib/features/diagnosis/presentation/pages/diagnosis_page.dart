import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_constants.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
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
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: SafeArea(
        child: BlocBuilder<DiagnosisCubit, DiagnosisState>(
          builder: (context, state) {
            final cubit = context.read<DiagnosisCubit>();
            final busy = state.loading || state.predicting;
            const gap = SizedBox(height: AppDimensions.spaceLG);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _Header(),
                  gap,
                  ImagePreview(image: state.selectedImage),
                  gap,
                  DiagnosisActions(
                    disabled: busy,
                    onGallery: () => cubit.pickImage(ImageSource.gallery),
                    onCamera: () => cubit.pickImage(ImageSource.camera),
                  ),
                  gap,
                  if (busy)
                    const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    ),
                  if (state.prediction != null)
                    DiagnosisResultCard(prediction: state.prediction!),
                  if (state.error != null) _Error(state.error!),
                  const _Footer(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Icon(Icons.eco_rounded, size: 64, color: AppColors.primary),
        SizedBox(height: AppDimensions.spaceSM),
        Text('Plant Disease Detection', style: AppTextStyles.title),
      ],
    );
  }
}

class _Error extends StatelessWidget {
  final String message;
  const _Error(this.message);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppDimensions.spaceSM),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: AppTextStyles.bodySmall.copyWith(color: AppColors.error),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: AppDimensions.spaceMD),
      child: Text(
        'Diagnosis runs on this device and does not '
        'require an internet connection.',
        textAlign: TextAlign.center,
        style: AppTextStyles.bodySmall,
      ),
    );
  }
}