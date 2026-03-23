import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/providers/control_provider.dart';
import '../widgets/auto_mode_card.dart';
import '../widgets/fan_speed_slider.dart';
import '../widgets/light_toggle_card.dart';
import '../widgets/watering_button.dart';

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Control')),
      body: Consumer<ControlProvider>(
        builder: (context, provider, _) {
          // Show snackbar when feedback changes
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (provider.lastFeedback != null) {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(
                        provider.lastCommandSuccess
                            ? Icons.check_circle_outline
                            : Icons.error_outline,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(provider.lastFeedback!)),
                    ],
                  ),
                  backgroundColor: provider.lastCommandSuccess
                      ? AppColors.statusGood
                      : AppColors.statusCritical,
                  duration: const Duration(seconds: 3),
                ),
              );
              provider.clearFeedback();
            }
          });

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('Plant Controls', style: AppTextStyles.headingSmall),
              ),
              WateringButton(
                isWatering: provider.isWatering,
                isDisabled: provider.isSendingCommand,
                onTap: provider.waterPlant,
              ),
              const SizedBox(height: 10),
              AutoModeCard(
                isAutoMode: provider.isAutoMode,
                onToggle: provider.toggleAutoMode,
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('Environment', style: AppTextStyles.headingSmall),
              ),
              LightToggleCard(
                isOn: provider.isLightOn,
                isDisabled: provider.isSendingCommand,
                onToggle: (_) => provider.toggleLight(),
              ),
              const SizedBox(height: 10),
              FanSpeedSlider(
                speed: provider.fanSpeed,
                isDisabled: provider.isSendingCommand,
                onChanged: provider.setFanSpeed,
              ),
              if (provider.isSendingCommand) ...[
                const SizedBox(height: 16),
                const LinearProgressIndicator(color: AppColors.primary),
                const SizedBox(height: 8),
                Center(
                  child: Text('Sending command...', style: AppTextStyles.bodySmall),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
