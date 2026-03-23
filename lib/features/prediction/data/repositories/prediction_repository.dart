import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/plant_prediction.dart';

class PredictionRepository {
  Future<PlantPrediction> fetchPrediction() async {
    await Future.delayed(AppConstants.simulatedApiDelay);

    final jsonString = await rootBundle.loadString('assets/data/mock_sensor_data.json');
    final data = json.decode(jsonString) as Map<String, dynamic>;
    final rawPoints = data['predictions'] as List<dynamic>;

    final points = rawPoints.map((p) {
      final map = p as Map<String, dynamic>;
      return PredictionPoint(
        hoursAhead: (map['hours_ahead'] as num).toInt(),
        predictedMoisture: (map['predicted_moisture'] as num).toDouble(),
        predictedTemperature: (map['predicted_temperature'] as num).toDouble(),
      );
    }).toList();

    final minMoisture = points.map((p) => p.predictedMoisture).reduce((a, b) => a < b ? a : b);

    String action;
    if (minMoisture < 25) {
      action = 'Water your plant within 12 hours to prevent wilting.';
    } else if (minMoisture < 35) {
      action = 'Consider watering tomorrow morning.';
    } else {
      action = 'No immediate action needed. Keep monitoring.';
    }

    return PlantPrediction(
      points: points,
      recommendedAction: action,
      confidence: 0.87,
      generatedAt: DateTime.now(),
    );
  }
}
