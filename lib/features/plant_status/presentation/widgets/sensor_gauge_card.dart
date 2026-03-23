import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/sensor_value_mapper.dart';
import '../../../../core/widgets/status_badge.dart';

class SensorGaugeCard extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final double progress; // 0.0 to 1.0
  final SensorStatus status;
  final IconData icon;
  final Color iconColor;

  const SensorGaugeCard({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.progress,
    required this.status,
    required this.icon,
    required this.iconColor,
  });

  Color get _progressColor {
    switch (status) {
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(label, style: AppTextStyles.labelMedium),
                ),
                StatusBadge(status: status),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(value, style: AppTextStyles.sensorValue),
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(unit, style: AppTextStyles.sensorUnit),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                backgroundColor: AppColors.divider,
                valueColor: AlwaysStoppedAnimation<Color>(_progressColor),
                minHeight: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
