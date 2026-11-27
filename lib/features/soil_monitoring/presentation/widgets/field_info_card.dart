
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_card.dart';

class FieldInfoCard extends StatelessWidget {
  const FieldInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.eco, color: AppColors.primary),
              SizedBox(width: 8),
              Text(
                'Main Tomato Field',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Field ID: A23'),
          const SizedBox(height: 8),
          const Text('Sensor ID: SP32 - MOOCM'),
          const SizedBox(height: 8),
          const Text('Last Reading: 5 minutes ago'),
        ],
      ),
    );
  }
}
