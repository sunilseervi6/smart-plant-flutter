import '../constants/app_constants.dart';

enum SensorStatus { good, warning, critical }

enum MoistureLevel { dry, optimal, overwatered }

enum TemperatureLevel { cold, optimal, hot }

enum LightLevel { low, optimal, excess }

class SensorValueMapper {
  SensorValueMapper._();

  static SensorStatus moistureStatus(double value) {
    if (value < AppConstants.moistureLowThreshold) return SensorStatus.critical;
    if (value > AppConstants.moistureHighThreshold) return SensorStatus.warning;
    return SensorStatus.good;
  }

  static SensorStatus temperatureStatus(double value) {
    if (value < AppConstants.temperatureLowThreshold ||
        value > AppConstants.temperatureHighThreshold) {
      return SensorStatus.warning;
    }
    return SensorStatus.good;
  }

  static SensorStatus humidityStatus(double value) {
    if (value < AppConstants.humidityLowThreshold) return SensorStatus.critical;
    if (value > AppConstants.humidityHighThreshold) return SensorStatus.warning;
    return SensorStatus.good;
  }

  static SensorStatus lightStatus(double value) {
    if (value < AppConstants.lightLowThreshold) return SensorStatus.warning;
    if (value > AppConstants.lightHighThreshold) return SensorStatus.warning;
    return SensorStatus.good;
  }

  static SensorStatus overallStatus(
    double moisture,
    double temperature,
    double humidity,
    double light,
  ) {
    final statuses = [
      moistureStatus(moisture),
      temperatureStatus(temperature),
      humidityStatus(humidity),
      lightStatus(light),
    ];
    if (statuses.contains(SensorStatus.critical)) return SensorStatus.critical;
    if (statuses.contains(SensorStatus.warning)) return SensorStatus.warning;
    return SensorStatus.good;
  }

  static String statusLabel(SensorStatus status) {
    switch (status) {
      case SensorStatus.good:
        return 'Good';
      case SensorStatus.warning:
        return 'Warning';
      case SensorStatus.critical:
        return 'Critical';
    }
  }

  static String moistureSpeech(double value) {
    if (value < AppConstants.moistureLowThreshold) {
      return "I'm very thirsty! My soil moisture is only ${value.toStringAsFixed(0)}%. Please water me!";
    } else if (value > AppConstants.moistureHighThreshold) {
      return "I have too much water! My moisture is ${value.toStringAsFixed(0)}%. Let me dry out a bit.";
    }
    return "My moisture level is perfect at ${value.toStringAsFixed(0)}%. Thank you!";
  }

  static String overallSpeech(SensorStatus status, double moisture) {
    switch (status) {
      case SensorStatus.critical:
        return moistureSpeech(moisture);
      case SensorStatus.warning:
        return "I need a little attention. Some of my readings are outside the ideal range.";
      case SensorStatus.good:
        return "I am healthy and happy! All my vitals are looking great today.";
    }
  }
}
