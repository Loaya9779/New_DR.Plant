import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_card.dart';

class FieldInfoCard extends StatelessWidget {
  final DateTime? lastUpdate;

  const FieldInfoCard({super.key, this.lastUpdate});

  String _ago() {
    if (lastUpdate == null) return 'No reading yet';
    final s = DateTime.now().difference(lastUpdate!).inSeconds;
    if (s < 5) return 'Just now';
    if (s < 60) return '$s seconds ago';
    return '${s ~/ 60} minutes ago';
  }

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
          Text('Last Reading: ${_ago()}'),
        ],
      ),
    );
  }
}

