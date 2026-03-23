import 'package:flutter/material.dart';
import '../../../../core/services/tts_service.dart';
import '../../data/repositories/dashboard_repository.dart';
import '../entities/dashboard_summary.dart';

class DashboardProvider extends ChangeNotifier {
  final DashboardRepository _repository;
  final TtsService _ttsService;

  DashboardSummary? _summary;
  bool _isLoading = false;
  String? _errorMessage;
  bool _hasGreeted = false;

  DashboardProvider({
    required DashboardRepository repository,
    required TtsService ttsService,
  })  : _repository = repository,
        _ttsService = ttsService;

  DashboardSummary? get summary => _summary;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchSummary() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _summary = await _repository.fetchSummary();
      if (!_hasGreeted && _summary != null) {
        _hasGreeted = true;
        Future.delayed(const Duration(milliseconds: 500), () {
          _ttsService.speak(_summary!.greetingMessage);
        });
      }
    } catch (e) {
      _errorMessage = 'Could not load dashboard data.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> speakGreeting() async {
    if (_summary == null) return;
    await _ttsService.speak(_summary!.greetingMessage);
  }
}
