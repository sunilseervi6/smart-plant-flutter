import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class FanSpeedSlider extends StatelessWidget {
  final double speed;
  final bool isDisabled;
  final ValueChanged<double> onChanged;

  const FanSpeedSlider({
    super.key,
    required this.speed,
    required this.isDisabled,
    required this.onChanged,
  });

  String get _speedLabel {
    if (speed == 0) return 'Off';
    if (speed < 40) return 'Low';
    if (speed < 70) return 'Medium';
    return 'High';
  }

  Color get _speedColor {
    if (speed == 0) return AppColors.textHint;
    if (speed < 40) return AppColors.statusGood;
    if (speed < 70) return AppColors.statusWarning;
    return AppColors.statusCritical;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _speedColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.air, color: _speedColor, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Fan / Ventilation', style: AppTextStyles.headingSmall),
                      Text('Adjust airflow around your plant', style: AppTextStyles.bodyMedium),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _speedColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _speedLabel,
                    style: TextStyle(
                      color: _speedColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: _speedColor,
                inactiveTrackColor: AppColors.divider,
                thumbColor: _speedColor,
                overlayColor: _speedColor.withValues(alpha: 0.15),
              ),
              child: Slider(
                value: speed,
                min: 0,
                max: 100,
                divisions: 4,
                onChanged: isDisabled ? null : onChanged,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Off', style: TextStyle(fontSize: 11, color: AppColors.textHint)),
                Text('Low', style: TextStyle(fontSize: 11, color: AppColors.textHint)),
                Text('Med', style: TextStyle(fontSize: 11, color: AppColors.textHint)),
                Text('High', style: TextStyle(fontSize: 11, color: AppColors.textHint)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
