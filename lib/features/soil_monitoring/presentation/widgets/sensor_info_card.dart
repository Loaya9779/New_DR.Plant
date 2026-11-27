
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_card.dart';

class SensorInfoCard extends StatelessWidget {
  const SensorInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sensor Information (ESP32)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            children: [
              Icon(Icons.circle, color: Colors.green, size: 10),
              SizedBox(width: 8),
              Text('Connection Status: Connected'),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Icon(Icons.wifi, color: AppColors.primary),
              SizedBox(width: 8),
              Text('Signal Quality: Excellent'),
            ],
          ),
        ],
      ),
    );
  }
}
