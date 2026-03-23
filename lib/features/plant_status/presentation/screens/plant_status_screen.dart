import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/error_display.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/providers/plant_status_provider.dart';
import '../widgets/plant_speech_bubble.dart';
import '../widgets/sensor_gauge_card.dart';

class PlantStatusScreen extends StatefulWidget {
  const PlantStatusScreen({super.key});

  @override
  State<PlantStatusScreen> createState() => _PlantStatusScreenState();
}

class _PlantStatusScreenState extends State<PlantStatusScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlantStatusProvider>().fetchReading();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Plant Status'),
        actions: [
          Consumer<PlantStatusProvider>(
            builder: (context, provider, _) => IconButton(
              icon: const Icon(Icons.volume_up),
              tooltip: 'Hear plant speak',
              onPressed: provider.reading != null ? provider.speakStatus : null,
            ),
          ),
          Consumer<PlantStatusProvider>(
            builder: (context, provider, _) => IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh',
              onPressed: provider.fetchReading,
            ),
          ),
        ],
      ),
      body: Consumer<PlantStatusProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.reading == null) {
            return const LoadingIndicator(label: 'Reading sensors...');
          }
          if (provider.errorMessage != null && provider.reading == null) {
            return ErrorDisplay(
              message: provider.errorMessage!,
              onRetry: provider.fetchReading,
            );
          }
          final reading = provider.reading;
          if (reading == null) return const SizedBox.shrink();

          return RefreshIndicator(
            onRefresh: provider.fetchReading,
            color: AppColors.primary,
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              children: [
                PlantSpeechBubble(
                  message: reading.speechMessage,
                  onSpeak: provider.speakStatus,
                ),
                const SizedBox(height: 16),
                Text('Sensor Readings', style: AppTextStyles.headingSmall),
                const SizedBox(height: 8),
                SensorGaugeCard(
                  label: 'Soil Moisture',
                  value: reading.moisture.toStringAsFixed(1),
                  unit: '%',
                  progress: reading.moisture / 100,
                  status: reading.moistureStatus,
                  icon: Icons.water_drop,
                  iconColor: AppColors.water,
                ),
                SensorGaugeCard(
                  label: 'Temperature',
                  value: reading.temperature.toStringAsFixed(1),
                  unit: '°C',
                  progress: (reading.temperature - 10) / 30,
                  status: reading.temperatureStatus,
                  icon: Icons.thermostat,
                  iconColor: Colors.orange,
                ),
                SensorGaugeCard(
                  label: 'Humidity',
                  value: reading.humidity.toStringAsFixed(1),
                  unit: '%',
                  progress: reading.humidity / 100,
                  status: reading.humidityStatus,
                  icon: Icons.cloud,
                  iconColor: Colors.blueGrey,
                ),
                SensorGaugeCard(
                  label: 'Light Level',
                  value: reading.lightLevel.toStringAsFixed(1),
                  unit: '%',
                  progress: reading.lightLevel / 100,
                  status: reading.lightStatus,
                  icon: Icons.wb_sunny,
                  iconColor: AppColors.sun,
                ),
                const SizedBox(height: 8),
                if (provider.isLoading)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: LinearProgressIndicator(color: AppColors.primary),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
