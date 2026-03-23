import '../../../../core/utils/sensor_value_mapper.dart';

class PlantSensorReading {
  final double moisture;
  final double temperature;
  final double humidity;
  final double lightLevel;
  final DateTime timestamp;

  const PlantSensorReading({
    required this.moisture,
    required this.temperature,
    required this.humidity,
    required this.lightLevel,
    required this.timestamp,
  });

  SensorStatus get moistureStatus => SensorValueMapper.moistureStatus(moisture);
  SensorStatus get temperatureStatus => SensorValueMapper.temperatureStatus(temperature);
  SensorStatus get humidityStatus => SensorValueMapper.humidityStatus(humidity);
  SensorStatus get lightStatus => SensorValueMapper.lightStatus(lightLevel);

  SensorStatus get overallStatus => SensorValueMapper.overallStatus(
        moisture,
        temperature,
        humidity,
        lightLevel,
      );

  bool get isHealthy => overallStatus == SensorStatus.good;

  String get speechMessage =>
      SensorValueMapper.overallSpeech(overallStatus, moisture);
}
