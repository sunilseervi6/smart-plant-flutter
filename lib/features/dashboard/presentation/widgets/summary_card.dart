import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/dashboard_summary.dart';

class SummaryCard extends StatelessWidget {
  final DashboardSummary summary;

  const SummaryCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Overall Health', style: AppTextStyles.headingSmall),
                const Spacer(),
                StatusBadge(status: summary.overallStatus),
              ],
            ),
            const SizedBox(height: 16),
            _InfoRow(
              icon: Icons.schedule,
              iconColor: AppColors.textHint,
              label: 'Last updated',
              value: DateFormatter.toRelativeTime(summary.lastUpdated),
            ),
            const Divider(height: 20),
            _InfoRow(
              icon: Icons.water_drop,
              iconColor: AppColors.water,
              label: 'Moisture',
              value: '${summary.moisture.toStringAsFixed(1)}%',
            ),
            const SizedBox(height: 10),
            _InfoRow(
              icon: Icons.thermostat,
              iconColor: Colors.orange,
              label: 'Temperature',
              value: '${summary.temperature.toStringAsFixed(1)}°C',
            ),
            const SizedBox(height: 10),
            _InfoRow(
              icon: Icons.cloud,
              iconColor: Colors.blueGrey,
              label: 'Humidity',
              value: '${summary.humidity.toStringAsFixed(1)}%',
            ),
            const SizedBox(height: 10),
            _InfoRow(
              icon: Icons.wb_sunny,
              iconColor: AppColors.sun,
              label: 'Light Level',
              value: '${summary.lightLevel.toStringAsFixed(1)}%',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 18),
        const SizedBox(width: 10),
        Text(label, style: AppTextStyles.bodyMedium),
        const Spacer(),
        Text(value, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
      ],
    );
  }
}
