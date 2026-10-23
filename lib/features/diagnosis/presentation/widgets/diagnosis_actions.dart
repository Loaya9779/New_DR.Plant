import 'package:flutter/material.dart';

class DiagnosisActions extends StatelessWidget {
  final bool disabled;
  final VoidCallback onGallery;
  final VoidCallback onCamera;

  const DiagnosisActions({
    super.key,
    required this.disabled,
    required this.onGallery,
    required this.onCamera,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: disabled ? null : onGallery,
          icon: const Icon(Icons.photo_library),
          label: const Text('Choose from Gallery'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: disabled ? null : onCamera,
          icon: const Icon(Icons.camera_alt),
          label: const Text('Take a Photo'),
        ),
      ],
    );
  }
}