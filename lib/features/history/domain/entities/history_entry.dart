import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/sensor_value_mapper.dart';

class HistoryEntry {
  final String id;
  final double moisture;
  final double temperature;
  final double humidity;
  final double lightLevel;
  final DateTime timestamp;
  final String notes;

  const HistoryEntry({
    required this.id,
    required this.moisture,
    required this.temperature,
    required this.humidity,
    required this.lightLevel,
    required this.timestamp,
    this.notes = '',
  });

  String get formattedDate => DateFormatter.toDisplayDate(timestamp);
  String get relativeTime => DateFormatter.toRelativeTime(timestamp);

  SensorStatus get overallStatus => SensorValueMapper.overallStatus(
        moisture, temperature, humidity, lightLevel,
      );
}
