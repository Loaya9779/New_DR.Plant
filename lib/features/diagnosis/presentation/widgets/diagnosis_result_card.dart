import 'package:flutter/material.dart';
import '../../data/models/disease_care_info.dart';
import '../../data/models/plant_prediction.dart';

class DiagnosisResultCard extends StatelessWidget {
  final PlantPrediction prediction;
  const DiagnosisResultCard({super.key, required this.prediction});

  Color _color(double c) => c >= 80
      ? const Color(0xFF2E7D32)
      : c >= 50
          ? const Color(0xFFF9A825)
          : const Color(0xFFC62828);

  @override
  Widget build(BuildContext context) {
    final info = DiseaseCareData.forClass(prediction.className);
    final conf = prediction.confidence.clamp(0, 100).toDouble();
    final color = _color(conf);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.green.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(Icons.local_florist_rounded, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  prediction.className.replaceAll('_', ' '),
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
            ]),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Confidence'),
                Text('${conf.toStringAsFixed(1)}%',
                    style: TextStyle(
                        fontWeight: FontWeight.w700, color: color)),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: conf / 100,
                minHeight: 8,
                color: color,
                backgroundColor: color.withOpacity(0.15),
              ),
            ),
            if (info != null) ...[
              const SizedBox(height: 20),
              _section(Icons.search_rounded, 'Cause', info.cause,
                  const Color(0xFF1565C0)),
              _section(Icons.medical_services_rounded, 'Treatment',
                  info.treatment, const Color(0xFFC62828)),
              _section(Icons.shield_rounded, 'Prevention',
                  info.prevention, const Color(0xFF2E7D32)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _section(IconData icon, String title, String text, Color c) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.withOpacity(0.07),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: c, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontWeight: FontWeight.w700, color: c)),
                const SizedBox(height: 4),
                Text(text, style: const TextStyle(height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}