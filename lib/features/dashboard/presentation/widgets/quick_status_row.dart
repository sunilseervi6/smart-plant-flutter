import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/sensor_value_mapper.dart';
import '../../domain/entities/dashboard_summary.dart';

class QuickStatusRow extends StatelessWidget {
  final DashboardSummary summary;

  const QuickStatusRow({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: _QuickTile(
              icon: Icons.water_drop,
              iconColor: AppColors.water,
              label: 'Moisture',
              value: '${summary.moisture.toStringAsFixed(0)}%',
              status: SensorValueMapper.moistureStatus(summary.moisture),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _QuickTile(
              icon: Icons.thermostat,
              iconColor: Colors.orange,
              label: 'Temp',
              value: '${summary.temperature.toStringAsFixed(1)}°C',
              status: SensorValueMapper.temperatureStatus(summary.temperature),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _QuickTile(
              icon: Icons.wb_sunny,
              iconColor: AppColors.sun,
              label: 'Light',
              value: '${summary.lightLevel.toStringAsFixed(0)}%',
              status: SensorValueMapper.lightStatus(summary.lightLevel),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final SensorStatus status;

  const _QuickTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.status,
  });

  Color get _bgColor {
    switch (status) {
      case SensorStatus.good:
        return AppColors.statusGoodLight;
      case SensorStatus.warning:
        return AppColors.statusWarningLight;
      case SensorStatus.critical:
        return AppColors.statusCriticalLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 22),
          const SizedBox(height: 6),
          Text(value, style: AppTextStyles.headingSmall),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }
}
