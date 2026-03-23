class PlantSensorModel {
  final double moisture;
  final double temperature;
  final double humidity;
  final double lightLevel;
  final DateTime timestamp;

  const PlantSensorModel({
    required this.moisture,
    required this.temperature,
    required this.humidity,
    required this.lightLevel,
    required this.timestamp,
  });

  factory PlantSensorModel.fromJson(Map<String, dynamic> json) {
    return PlantSensorModel(
      moisture: (json['moisture'] as num).toDouble(),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      lightLevel: (json['light_level'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'moisture': moisture,
        'temperature': temperature,
        'humidity': humidity,
        'light_level': lightLevel,
        'timestamp': timestamp.toIso8601String(),
      };
}
