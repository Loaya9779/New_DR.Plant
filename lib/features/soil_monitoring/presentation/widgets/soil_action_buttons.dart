import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class SoilActionButtons extends StatelessWidget {
  final bool connected;
  final bool connecting;
  final VoidCallback? onConnect;
  final VoidCallback? onRefresh;
  final VoidCallback? onHistory;

  const SoilActionButtons({
    super.key,
    this.connected = false,
    this.connecting = false,
    this.onConnect,
    this.onRefresh,
    this.onHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: connecting
                ? null
                : () {
                    if (!connected) onConnect?.call();
                    onRefresh?.call();
                  },
            icon: Icon(connected ? Icons.refresh : Icons.bluetooth),
            label: Text(
              connecting
                  ? 'Searching for ESP32...'
                  : connected
                  ? 'Refresh Current Readings'
                  : 'Connect to ESP32',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: onHistory,
            icon: const Icon(Icons.history),
            label: const Text('View Historical Readings'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.surface,
              foregroundColor: AppColors.primary,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
