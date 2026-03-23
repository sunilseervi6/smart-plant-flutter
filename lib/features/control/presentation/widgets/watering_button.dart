import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class WateringButton extends StatelessWidget {
  final bool isWatering;
  final bool isDisabled;
  final VoidCallback onTap;

  const WateringButton({
    super.key,
    required this.isWatering,
    required this.isDisabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.waterLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.water_drop, color: AppColors.water, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Water Plant', style: AppTextStyles.headingSmall),
                      Text(
                        isWatering ? 'Watering in progress...' : 'Manually water your plant',
                        style: AppTextStyles.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isDisabled || isWatering ? null : onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.water,
                  disabledBackgroundColor: AppColors.waterLight,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: isWatering
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text('Watering...', style: AppTextStyles.buttonText),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.water_drop, size: 18, color: Colors.white),
                          const SizedBox(width: 8),
                          Text('Water Now', style: AppTextStyles.buttonText),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
