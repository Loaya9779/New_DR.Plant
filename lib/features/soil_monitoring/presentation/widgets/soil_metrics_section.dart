import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_card.dart';

class SoilMetricsSection extends StatelessWidget {
  final double? moisture;
  final double? temperature;
  final double? humidity;

  const SoilMetricsSection({
    super.key,
    this.moisture,
    this.temperature,
    this.humidity,
  });

  String _fmt(double? v, String unit) =>
      v == null ? '—' : '${v.round()}$unit';

  String get _status {
    final m = moisture;
    if (m == null) return 'No data';
    if (m < 30) return 'Dry';
    if (m < 40) return 'Low';
    return m <= 70 ? 'Good' : 'Wet';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _metricCard(
                icon: Icons.water_drop,
                title: 'Soil Moisture',
                value: _fmt(moisture, '%'),
                subtitle: moisture == null
                    ? 'Waiting for sensor'
                    : 'Soil moisture level',
                status: _status,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _metricCard(
                icon: Icons.thermostat,
                title: 'Temperature',
                value: _fmt(temperature, '°C'),
                subtitle: 'Air temperature',
                status: temperature == null ? 'No data' : 'Live',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _metricCard(
                icon: Icons.cloud_outlined,
                title: 'Air Humidity',
                value: _fmt(humidity, '%'),
                subtitle: 'Relative humidity',
                status: humidity == null ? 'No data' : 'Live',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _metricCard(
                icon: Icons.science_outlined,
                title: 'Soil pH',
                value: '—',
                subtitle: 'Acidity level',
                status: 'No sensor',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _metricCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
    required String status,
  }) {
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontSize: 13)),
          Text(
            value,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              status,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

