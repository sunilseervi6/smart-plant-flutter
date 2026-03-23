import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/sensor_value_mapper.dart';
import '../../domain/entities/dashboard_summary.dart';

class PlantGreetingBanner extends StatelessWidget {
  final DashboardSummary summary;
  final VoidCallback onSpeak;

  const PlantGreetingBanner({
    super.key,
    required this.summary,
    required this.onSpeak,
  });

  Color get _bannerColor {
    switch (summary.overallStatus) {
      case SensorStatus.good:
        return AppColors.statusGoodLight;
      case SensorStatus.warning:
        return AppColors.statusWarningLight;
      case SensorStatus.critical:
        return AppColors.statusCriticalLight;
    }
  }

  Color get _iconColor {
    switch (summary.overallStatus) {
      case SensorStatus.good:
        return AppColors.statusGood;
      case SensorStatus.warning:
        return AppColors.statusWarning;
      case SensorStatus.critical:
        return AppColors.statusCritical;
    }
  }

  IconData get _statusIcon {
    switch (summary.overallStatus) {
      case SensorStatus.good:
        return Icons.eco;
      case SensorStatus.warning:
        return Icons.warning_amber_rounded;
      case SensorStatus.critical:
        return Icons.water_drop;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _bannerColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: _iconColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(_statusIcon, color: _iconColor, size: 36),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your plant says:', style: AppTextStyles.labelMedium),
                const SizedBox(height: 4),
                Text(
                  summary.greetingMessage,
                  style: AppTextStyles.speechBubble.copyWith(
                    fontStyle: FontStyle.normal,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onSpeak,
            borderRadius: BorderRadius.circular(24),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _iconColor.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.volume_up, color: _iconColor, size: 22),
            ),
          ),
        ],
      ),
    );
  }
}
