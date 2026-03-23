import '../../../../core/utils/sensor_value_mapper.dart';

class DashboardSummary {
  final double moisture;
  final double temperature;
  final double humidity;
  final double lightLevel;
  final DateTime lastUpdated;
  final SensorStatus overallStatus;

  const DashboardSummary({
    required this.moisture,
    required this.temperature,
    required this.humidity,
    required this.lightLevel,
    required this.lastUpdated,
    required this.overallStatus,
  });

  String get greetingMessage {
    switch (overallStatus) {
      case SensorStatus.good:
        return "I'm healthy and happy! All my vitals look great today. 🌱";
      case SensorStatus.warning:
        return "I need a little attention. Some readings are outside the ideal range.";
      case SensorStatus.critical:
        return "I'm struggling! My soil moisture is ${moisture.toStringAsFixed(0)}%. Please water me!";
    }
  }
}
