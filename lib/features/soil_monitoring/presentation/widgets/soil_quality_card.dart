import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_card.dart';

class SoilQualityCard extends StatelessWidget {
  final double? moisture;
  final bool connected;

  const SoilQualityCard({super.key, this.moisture, this.connected = false});

  String get _status {
    final m = moisture;
    if (m == null) return 'No data';
    if (m < 30) return 'Dry';
    if (m < 40) return 'Low';
    return m <= 70 ? 'Good' : 'Wet';
  }

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      child: Column(
        children: [
          const Text(
            'Overall Soil Quality',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Based on soil moisture only (no pH / NPK sensor)',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 25),

          SizedBox(
            width: 140,
            height: 140,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox.expand(
                  child: CircularProgressIndicator(
                    value: ((moisture ?? 0) / 100).clamp(0.0, 1.0),
                    strokeWidth: 10,
                    backgroundColor: AppColors.surface,
                    color: AppColors.primary,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.eco,
                      color: AppColors.primary,
                    ),
                    Text(
                      moisture == null ? '—' : '${moisture!.round()}%',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _status,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              connected
                  ? 'Showing live soil moisture from the sensor.'
                  : 'Sensor not connected. Tap Connect to ESP32 below.',
              style: const TextStyle(
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

