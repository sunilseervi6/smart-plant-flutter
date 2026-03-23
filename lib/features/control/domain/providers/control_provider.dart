import 'package:flutter/material.dart';
import '../../../../core/services/tts_service.dart';
import '../../data/repositories/control_repository.dart';
import '../entities/control_command.dart';

class ControlProvider extends ChangeNotifier {
  final ControlRepository _repository;
  final TtsService _ttsService;

  bool _isWatering = false;
  bool _isLightOn = false;
  double _fanSpeed = 0;
  bool _isAutoMode = false;
  bool _isSendingCommand = false;
  String? _lastFeedback;
  bool _lastCommandSuccess = true;

  ControlProvider({
    required ControlRepository repository,
    required TtsService ttsService,
  })  : _repository = repository,
        _ttsService = ttsService;

  bool get isWatering => _isWatering;
  bool get isLightOn => _isLightOn;
  double get fanSpeed => _fanSpeed;
  bool get isAutoMode => _isAutoMode;
  bool get isSendingCommand => _isSendingCommand;
  String? get lastFeedback => _lastFeedback;
  bool get lastCommandSuccess => _lastCommandSuccess;

  Future<void> waterPlant() async {
    if (_isWatering || _isSendingCommand) return;

    _isWatering = true;
    _isSendingCommand = true;
    _lastFeedback = null;
    notifyListeners();

    final command = ControlCommand(
      type: CommandType.water,
      value: true,
      sentAt: DateTime.now(),
      status: CommandStatus.pending,
    );

    final result = await _repository.sendCommand(command);
    _lastCommandSuccess = result.isSuccessful;

    if (result.isSuccessful) {
      _lastFeedback = 'Watering started! Your plant will thank you.';
      await Future.delayed(const Duration(seconds: 3));
      _isWatering = false;
      _lastFeedback = 'Watering complete! I feel much better now.';
      await _ttsService.speak('Watering complete! I feel much better now, thank you!');
    } else {
      _isWatering = false;
      _lastFeedback = 'Failed to start watering. Please try again.';
    }

    _isSendingCommand = false;
    notifyListeners();
  }

  Future<void> toggleLight() async {
    if (_isSendingCommand) return;

    _isSendingCommand = true;
    _lastFeedback = null;
    notifyListeners();

    final command = ControlCommand(
      type: CommandType.toggleLight,
      value: !_isLightOn,
      sentAt: DateTime.now(),
      status: CommandStatus.pending,
    );

    final result = await _repository.sendCommand(command);
    _lastCommandSuccess = result.isSuccessful;

    if (result.isSuccessful) {
      _isLightOn = !_isLightOn;
      _lastFeedback = _isLightOn ? 'Grow light turned ON.' : 'Grow light turned OFF.';
    } else {
      _lastFeedback = 'Failed to toggle light. Please try again.';
    }

    _isSendingCommand = false;
    notifyListeners();
  }

  Future<void> setFanSpeed(double speed) async {
    if (_isSendingCommand) return;

    _isSendingCommand = true;
    _lastFeedback = null;
    notifyListeners();

    final command = ControlCommand(
      type: CommandType.setFanSpeed,
      value: speed,
      sentAt: DateTime.now(),
      status: CommandStatus.pending,
    );

    final result = await _repository.sendCommand(command);
    _lastCommandSuccess = result.isSuccessful;

    if (result.isSuccessful) {
      _fanSpeed = speed;
      final label = speed == 0
          ? 'off'
          : speed < 40
              ? 'low'
              : speed < 70
                  ? 'medium'
                  : 'high';
      _lastFeedback = 'Fan speed set to $label.';
    } else {
      _lastFeedback = 'Failed to set fan speed.';
    }

    _isSendingCommand = false;
    notifyListeners();
  }

  void toggleAutoMode() {
    _isAutoMode = !_isAutoMode;
    _lastFeedback = _isAutoMode
        ? 'Auto mode ON. I will water myself when needed!'
        : 'Auto mode OFF. Manual control enabled.';
    _lastCommandSuccess = true;
    notifyListeners();

    if (_isAutoMode) {
      _ttsService.speak('Auto mode activated. I will take care of myself!');
    }
  }

  void clearFeedback() {
    _lastFeedback = null;
    notifyListeners();
  }
}
