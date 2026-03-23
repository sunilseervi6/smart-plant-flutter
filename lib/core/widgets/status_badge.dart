import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/sensor_value_mapper.dart';

class StatusBadge extends StatelessWidget {
  final SensorStatus status;
  final String? labelOverride;
  final double fontSize;

  const StatusBadge({
    super.key,
    required this.status,
    this.labelOverride,
    this.fontSize = 12,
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

  Color get _textColor {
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        labelOverride ?? SensorValueMapper.statusLabel(status),
        style: TextStyle(
          color: _textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
