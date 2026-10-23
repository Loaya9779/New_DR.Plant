import 'package:flutter/material.dart';

class AllPlantsStatus extends StatelessWidget {
  final bool isLoading;
  final String? error;
  final bool hasPlants;
  final VoidCallback onRetry;

  const AllPlantsStatus({
    super.key,
    required this.isLoading,
    required this.error,
    required this.hasPlants,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && !hasPlants) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (error != null && !hasPlants) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 12),
              Text(
                error!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text('Try Again'),
              ),
            ],
          ),
        ),
      );
    }

    return const Center(
      child: Text('No plants found'),
    );
  }
}