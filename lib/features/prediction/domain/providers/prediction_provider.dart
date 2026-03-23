import 'package:flutter/material.dart';
import '../../../../core/services/tts_service.dart';
import '../../../../core/utils/sensor_value_mapper.dart';
import '../../data/repositories/prediction_repository.dart';
import '../entities/plant_prediction.dart';

class PredictionProvider extends ChangeNotifier {
  final PredictionRepository _repository;
  final TtsService _ttsService;

  PlantPrediction? _prediction;
  bool _isLoading = false;
  String? _errorMessage;

  PredictionProvider({
    required PredictionRepository repository,
    required TtsService ttsService,
  })  : _repository = repository,
        _ttsService = ttsService;

  PlantPrediction? get prediction => _prediction;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchPrediction() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _prediction = await _repository.fetchPrediction();
      if (_prediction!.urgencyLevel == SensorStatus.critical) {
        _ttsService.speak(_prediction!.urgencySpeech);
      }
    } catch (e) {
      _errorMessage = 'Failed to load predictions.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> speakPrediction() async {
    if (_prediction == null) return;
    await _ttsService.speak(_prediction!.urgencySpeech);
  }
}
