class HistoryEntryModel {
  final String id;
  final double moisture;
  final double temperature;
  final double humidity;
  final double lightLevel;
  final DateTime timestamp;
  final String notes;

  const HistoryEntryModel({
    required this.id,
    required this.moisture,
    required this.temperature,
    required this.humidity,
    required this.lightLevel,
    required this.timestamp,
    this.notes = '',
  });

  factory HistoryEntryModel.fromJson(Map<String, dynamic> json) {
    return HistoryEntryModel(
      id: json['id'] as String,
      moisture: (json['moisture'] as num).toDouble(),
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      lightLevel: (json['light_level'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      notes: (json['notes'] as String?) ?? '',
    );
  }
}
