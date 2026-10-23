import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class PlantDetailsContent extends StatelessWidget {
  final Map<String, dynamic> details;
  final String category;

  const PlantDetailsContent({
    super.key,
    required this.details,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final description = _get(['description', 'overview', 'about', 'summary']);
    final watering = _get(['watering', 'waterRequirements', 'waterNeeds']);
    final sunlight = _get(['sunlight', 'light', 'lightRequirements']);
    final soil = _get(['soil', 'soilType', 'soilRequirements']);
    final difficulty = _get(['difficulty', 'careDifficulty', 'difficultyLevel']);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (description != null) ...[
          _title('About'),
          const SizedBox(height: 10),
          _card(
            Text(
              description,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
        if (watering != null || sunlight != null || soil != null) ...[
          _title('Care Guide'),
          const SizedBox(height: 10),
          _card(
            Column(
              children: [
                if (watering != null)
                  _careRow(Icons.water_drop_outlined, 'Watering', watering),
                if (watering != null && (sunlight != null || soil != null))
                  const Divider(color: AppColors.border, height: 24),
                if (sunlight != null)
                  _careRow(Icons.wb_sunny_outlined, 'Sunlight', sunlight),
                if (sunlight != null && soil != null)
                  const Divider(color: AppColors.border, height: 24),
                if (soil != null)
                  _careRow(Icons.grass_outlined, 'Soil', soil),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
        if (difficulty != null) ...[
          _title('Care Difficulty'),
          const SizedBox(height: 10),
          _card(
            _careRow(
              Icons.spa_outlined,
              'Difficulty',
              difficulty,
            ),
          ),
        ],
      ],
    );
  }

  Widget _title(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _card(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }

  Widget _careRow(IconData icon, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String? _get(List<String> keys) {
    for (final key in keys) {
      final value = _find(details, key);
      if (value == null) continue;

      final text = _format(value);
      if (text.isNotEmpty) return text;
    }
    return null;
  }

  dynamic _find(Map<String, dynamic> data, String key) {
    for (final entry in data.entries) {
      if (entry.key.toLowerCase().replaceAll('_', '') ==
              key.toLowerCase().replaceAll('_', '') &&
          entry.value != null) {
        return entry.value;
      }
    }

    for (final value in data.values) {
      if (value is Map) {
        final result = _find(Map<String, dynamic>.from(value), key);
        if (result != null) return result;
      }
    }
    return null;
  }

  String _format(dynamic value) {
    if (value is String || value is num || value is bool) {
      final text = value.toString().trim();
      return text.toLowerCase() == 'null' ? '' : text;
    }

    if (value is List) {
      return value.map(_format).where((e) => e.isNotEmpty).join(', ');
    }

    if (value is Map) {
      return value.values.map(_format).where((e) => e.isNotEmpty).join('\n');
    }

    return '';
  }
}