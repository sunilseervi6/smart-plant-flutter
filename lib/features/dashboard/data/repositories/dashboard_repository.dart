import '../../../../core/utils/sensor_value_mapper.dart';
import '../../../plant_status/data/repositories/plant_status_repository.dart';
import '../../domain/entities/dashboard_summary.dart';

class DashboardRepository {
  final PlantStatusRepository _plantStatusRepository;

  DashboardRepository({required PlantStatusRepository plantStatusRepository})
      : _plantStatusRepository = plantStatusRepository;

  Future<DashboardSummary> fetchSummary() async {
    final reading = await _plantStatusRepository.fetchCurrentReading();
    return DashboardSummary(
      moisture: reading.moisture,
      temperature: reading.temperature,
      humidity: reading.humidity,
      lightLevel: reading.lightLevel,
      lastUpdated: reading.timestamp,
      overallStatus: SensorValueMapper.overallStatus(
        reading.moisture,
        reading.temperature,
        reading.humidity,
        reading.lightLevel,
      ),
    );
  }
}
