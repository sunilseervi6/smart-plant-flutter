import 'package:flutter/material.dart';
import '../../../../core/services/tts_service.dart';
import '../../../../core/utils/sensor_value_mapper.dart';
import '../../data/repositories/plant_status_repository.dart';
import '../entities/plant_sensor_reading.dart';

class PlantStatusProvider extends ChangeNotifier {
  final PlantStatusRepository _repository;
  final TtsService _ttsService;

  PlantSensorReading? _reading;
  bool _isLoading = false;
  String? _errorMessage;
  SensorStatus? _lastStatus;

  PlantStatusProvider({
    required PlantStatusRepository repository,
    required TtsService ttsService,
  })  : _repository = repository,
        _ttsService = ttsService;

  PlantSensorReading? get reading => _reading;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchReading() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _reading = await _repository.fetchCurrentReading();
      _checkAndSpeakIfStatusChanged();
    } catch (e) {
      _errorMessage = 'Failed to fetch sensor data. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> speakStatus() async {
    if (_reading == null) return;
    await _ttsService.speak(_reading!.speechMessage);
  }

  void _checkAndSpeakIfStatusChanged() {
    if (_reading == null) return;
    final currentStatus = _reading!.overallStatus;
    if (currentStatus != _lastStatus && currentStatus == SensorStatus.critical) {
      _ttsService.speak(_reading!.speechMessage);
    }
    _lastStatus = currentStatus;
  }
}
