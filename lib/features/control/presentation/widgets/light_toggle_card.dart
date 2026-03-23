import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class LightToggleCard extends StatelessWidget {
  final bool isOn;
  final bool isDisabled;
  final ValueChanged<bool> onToggle;

  const LightToggleCard({
    super.key,
    required this.isOn,
    required this.isDisabled,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: isOn ? AppColors.sunLight : AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: (isOn ? AppColors.sun : Colors.grey).withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isOn ? AppColors.sun.withValues(alpha: 0.2) : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isOn ? Icons.wb_sunny : Icons.wb_sunny_outlined,
                color: isOn ? AppColors.sun : AppColors.textHint,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Grow Light', style: AppTextStyles.headingSmall),
                  Text(
                    isOn ? 'Light is ON' : 'Light is OFF',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isOn ? AppColors.sun : AppColors.textHint,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: isOn,
              onChanged: isDisabled ? null : onToggle,
              activeThumbColor: AppColors.sun,
              activeTrackColor: AppColors.sun.withValues(alpha: 0.4),
            ),
          ],
        ),
      ),
    );
  }
}
