class AppConstants {
  AppConstants._();

  // App info
  static const String appName = 'Smart Plant';
  static const String appSubtitle = 'That Talks';

  // Sensor thresholds
  static const double moistureLowThreshold = 35.0;
  static const double moistureHighThreshold = 80.0;
  static const double temperatureLowThreshold = 18.0;
  static const double temperatureHighThreshold = 30.0;
  static const double humidityLowThreshold = 40.0;
  static const double humidityHighThreshold = 85.0;
  static const double lightLowThreshold = 30.0;
  static const double lightHighThreshold = 90.0;

  // TTS settings
  static const double ttsSpeechRate = 0.45;
  static const double ttsVolume = 1.0;
  static const double ttsPitch = 1.0;
  static const String ttsLanguage = 'en-US';

  // Polling interval
  static const Duration sensorPollingInterval = Duration(seconds: 30);
  static const Duration simulatedApiDelay = Duration(milliseconds: 800);

  // Watering duration simulation
  static const Duration wateringDuration = Duration(seconds: 3);
}
