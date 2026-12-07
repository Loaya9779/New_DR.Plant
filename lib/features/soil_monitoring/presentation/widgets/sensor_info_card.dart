import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_card.dart';

class SensorInfoCard extends StatelessWidget {
  final bool connected;
  final bool connecting;
  final String? raw; // TEMP debug

  const SensorInfoCard({
    super.key,
    this.connected = false,
    this.connecting = false,
    this.raw,
  });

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
          Row(
            children: [
              Icon(
                Icons.circle,
                color: connected ? Colors.green : Colors.red,
                size: 10,
              ),
              const SizedBox(width: 8),
              Text(
                'Connection Status: '
                '${connected ? 'Connected' : connecting ? 'Searching...' : 'Disconnected'}',
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Row(
            children: [
              Icon(Icons.bluetooth, color: AppColors.primary),
              SizedBox(width: 8),
              Text('Link: Bluetooth (BLE)'),
            ],
          ),
          if (raw != null) ...[
            const SizedBox(height: 12),
            Text(
              raw!,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

