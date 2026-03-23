import '../../../../core/utils/sensor_value_mapper.dart';

class PredictionPoint {
  final int hoursAhead;
  final double predictedMoisture;
  final double predictedTemperature;

  const PredictionPoint({
    required this.hoursAhead,
    required this.predictedMoisture,
    required this.predictedTemperature,
  });
}

class PlantPrediction {
  final List<PredictionPoint> points;
  final String recommendedAction;
  final double confidence;
  final DateTime generatedAt;

  const PlantPrediction({
    required this.points,
    required this.recommendedAction,
    required this.confidence,
    required this.generatedAt,
  });

  SensorStatus get urgencyLevel {
    if (points.isEmpty) return SensorStatus.good;
    final minMoisture = points.map((p) => p.predictedMoisture).reduce((a, b) => a < b ? a : b);
    return SensorValueMapper.moistureStatus(minMoisture);
  }

  String get urgencySpeech {
    switch (urgencyLevel) {
      case SensorStatus.critical:
        return 'Alert! I will need water urgently within the next ${points.first.hoursAhead} hours. $recommendedAction';
      case SensorStatus.warning:
        return 'In about ${points.last.hoursAhead} hours, my moisture will drop. $recommendedAction';
      case SensorStatus.good:
        return "I'm looking good for the next day! $recommendedAction";
    }
  }
}
