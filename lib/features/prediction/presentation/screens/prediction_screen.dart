import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/error_display.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../domain/providers/prediction_provider.dart';
import '../widgets/prediction_chart.dart';
import '../widgets/recommendation_card.dart';

class PredictionScreen extends StatefulWidget {
  const PredictionScreen({super.key});

  @override
  State<PredictionScreen> createState() => _PredictionScreenState();
}

class _PredictionScreenState extends State<PredictionScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PredictionProvider>().fetchPrediction();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Predictions'),
        actions: [
          Consumer<PredictionProvider>(
            builder: (context, provider, _) => IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Refresh',
              onPressed: provider.fetchPrediction,
            ),
          ),
        ],
      ),
      body: Consumer<PredictionProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.prediction == null) {
            return const LoadingIndicator(label: 'Analyzing plant data...');
          }
          if (provider.errorMessage != null && provider.prediction == null) {
            return ErrorDisplay(
              message: provider.errorMessage!,
              onRetry: provider.fetchPrediction,
            );
          }
          final prediction = provider.prediction;
          if (prediction == null) return const SizedBox.shrink();

          return RefreshIndicator(
            onRefresh: provider.fetchPrediction,
            color: AppColors.primary,
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Next 24 Hours', style: AppTextStyles.headingSmall),
                ),
                const SizedBox(height: 8),
                PredictionChart(prediction: prediction),
                const SizedBox(height: 8),
                RecommendationCard(
                  prediction: prediction,
                  onSpeak: provider.speakPrediction,
                ),
                const SizedBox(height: 8),
                _ForecastTable(prediction: prediction),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ForecastTable extends StatelessWidget {
  final dynamic prediction;

  const _ForecastTable({required this.prediction});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Forecast Breakdown', style: AppTextStyles.headingSmall),
            const SizedBox(height: 12),
            Table(
              columnWidths: const {
                0: FlexColumnWidth(1.5),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(2),
              },
              children: [
                TableRow(
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: AppColors.divider)),
                  ),
                  children: [
                    _headerCell('Time'),
                    _headerCell('Moisture'),
                    _headerCell('Temp (°C)'),
                  ],
                ),
                ...prediction.points.map<TableRow>((p) => TableRow(
                      children: [
                        _dataCell('+${p.hoursAhead}h'),
                        _dataCell('${p.predictedMoisture.toStringAsFixed(1)}%'),
                        _dataCell('${p.predictedTemperature.toStringAsFixed(1)}°C'),
                      ],
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerCell(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text, style: AppTextStyles.labelMedium),
      );

  Widget _dataCell(String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(text, style: AppTextStyles.bodyMedium),
      );
}
