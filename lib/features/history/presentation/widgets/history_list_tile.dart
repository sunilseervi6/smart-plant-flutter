import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/sensor_value_mapper.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/history_entry.dart';

class HistoryListTile extends StatelessWidget {
  final HistoryEntry entry;

  const HistoryListTile({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.access_time, size: 14, color: AppColors.textHint),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(entry.formattedDate, style: AppTextStyles.bodySmall),
                ),
                StatusBadge(status: entry.overallStatus),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _SensorPill(
                  icon: Icons.water_drop,
                  color: AppColors.water,
                  value: '${entry.moisture.toStringAsFixed(0)}%',
                  status: SensorValueMapper.moistureStatus(entry.moisture),
                ),
                const SizedBox(width: 8),
                _SensorPill(
                  icon: Icons.thermostat,
                  color: Colors.orange,
                  value: '${entry.temperature.toStringAsFixed(1)}°C',
                  status: SensorValueMapper.temperatureStatus(entry.temperature),
                ),
                const SizedBox(width: 8),
                _SensorPill(
                  icon: Icons.wb_sunny,
                  color: AppColors.sun,
                  value: '${entry.lightLevel.toStringAsFixed(0)}%',
                  status: SensorValueMapper.lightStatus(entry.lightLevel),
                ),
              ],
            ),
            if (entry.notes.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(entry.notes, style: AppTextStyles.bodySmall),
            ],
          ],
        ),
      ),
    );
  }
}

class _SensorPill extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final SensorStatus status;

  const _SensorPill({
    required this.icon,
    required this.color,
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(value, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
        ],
      ),
    );
  }
}
