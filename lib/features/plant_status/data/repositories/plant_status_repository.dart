import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/plant_sensor_model.dart';
import '../../domain/entities/plant_sensor_reading.dart';

class PlantStatusRepository {
  Future<PlantSensorReading> fetchCurrentReading() async {
    await Future.delayed(AppConstants.simulatedApiDelay);

    final jsonString = await rootBundle.loadString('assets/data/mock_sensor_data.json');
    final data = json.decode(jsonString) as Map<String, dynamic>;
    final model = PlantSensorModel.fromJson(
      data['current_reading'] as Map<String, dynamic>,
    );

    // Simulate slight variation each call so UI feels live
    final now = DateTime.now();
    return PlantSensorReading(
      moisture: model.moisture + (now.second % 5) - 2,
      temperature: model.temperature + (now.second % 3) * 0.1,
      humidity: model.humidity + (now.second % 4) - 1,
      lightLevel: model.lightLevel + (now.second % 6) - 2,
      timestamp: now,
    );
  }
}
