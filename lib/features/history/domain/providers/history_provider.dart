import 'package:flutter/material.dart';
import '../../../../core/services/tts_service.dart';
import '../../data/repositories/history_repository.dart';
import '../entities/history_entry.dart';

class HistoryProvider extends ChangeNotifier {
  final HistoryRepository _repository;
  final TtsService _ttsService;

  List<HistoryEntry> _entries = [];
  bool _isLoading = false;
  String? _errorMessage;

  HistoryProvider({
    required HistoryRepository repository,
    required TtsService ttsService,
  })  : _repository = repository,
        _ttsService = ttsService;

  List<HistoryEntry> get entries => _entries;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchHistory() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _entries = await _repository.fetchHistory();
      _entries.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    } catch (e) {
      _errorMessage = 'Failed to load history. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> speakSummary() async {
    if (_entries.isEmpty) return;
    final latest = _entries.first;
    final message =
        'Here is your plant summary. The latest moisture reading was ${latest.moisture.toStringAsFixed(0)} percent. '
        'Temperature was ${latest.temperature.toStringAsFixed(1)} degrees Celsius. '
        'You have ${_entries.length} recorded readings in total.';
    await _ttsService.speak(message);
  }
}
