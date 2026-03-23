import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/sensor_value_mapper.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/plant_prediction.dart';

class RecommendationCard extends StatelessWidget {
  final PlantPrediction prediction;
  final VoidCallback onSpeak;

  const RecommendationCard({
    super.key,
    required this.prediction,
    required this.onSpeak,
  });

  IconData get _actionIcon {
    switch (prediction.urgencyLevel) {
      case SensorStatus.good:
        return Icons.check_circle;
      case SensorStatus.warning:
        return Icons.info_outline;
      case SensorStatus.critical:
        return Icons.warning_amber_rounded;
    }
  }

  Color get _iconColor {
    switch (prediction.urgencyLevel) {
      case SensorStatus.good:
        return AppColors.statusGood;
      case SensorStatus.warning:
        return AppColors.statusWarning;
      case SensorStatus.critical:
        return AppColors.statusCritical;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_actionIcon, color: _iconColor, size: 22),
                const SizedBox(width: 10),
                Text('Recommendation', style: AppTextStyles.headingSmall),
                const Spacer(),
                StatusBadge(status: prediction.urgencyLevel),
              ],
            ),
            const SizedBox(height: 12),
            Text(prediction.recommendedAction, style: AppTextStyles.bodyLarge),
            const SizedBox(height: 16),
            Row(
              children: [
                _StatChip(
                  label: 'Confidence',
                  value: '${(prediction.confidence * 100).toStringAsFixed(0)}%',
                  color: AppColors.primary,
                ),
                const SizedBox(width: 10),
                _StatChip(
                  label: 'Horizon',
                  value: '24 hrs',
                  color: AppColors.water,
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onSpeak,
                icon: const Icon(Icons.volume_up, size: 18),
                label: const Text('Hear Forecast'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatChip({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(value,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }
}
