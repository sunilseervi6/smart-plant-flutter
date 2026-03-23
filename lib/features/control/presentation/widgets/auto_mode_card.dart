import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class AutoModeCard extends StatelessWidget {
  final bool isAutoMode;
  final VoidCallback onToggle;

  const AutoModeCard({
    super.key,
    required this.isAutoMode,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: isAutoMode ? AppColors.primaryContainer : AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: (isAutoMode ? AppColors.primary : Colors.grey).withValues(alpha: 0.12),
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
                color: isAutoMode
                    ? AppColors.primary.withValues(alpha: 0.2)
                    : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.auto_mode,
                color: isAutoMode ? AppColors.primary : AppColors.textHint,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Auto Mode', style: AppTextStyles.headingSmall),
                  Text(
                    isAutoMode
                        ? 'Plant manages itself automatically'
                        : 'Manual control is active',
                    style: AppTextStyles.bodyMedium,
                  ),
                ],
              ),
            ),
            Switch(
              value: isAutoMode,
              onChanged: (_) => onToggle(),
              activeThumbColor: AppColors.primary,
              activeTrackColor: AppColors.primaryLight.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}
