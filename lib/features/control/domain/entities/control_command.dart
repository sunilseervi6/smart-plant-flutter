enum CommandType { water, toggleLight, setFanSpeed }

enum CommandStatus { pending, success, failed }

class ControlCommand {
  final CommandType type;
  final dynamic value;
  final DateTime sentAt;
  final CommandStatus status;

  const ControlCommand({
    required this.type,
    required this.value,
    required this.sentAt,
    required this.status,
  });

  bool get isSuccessful => status == CommandStatus.success;

  String get displayName {
    switch (type) {
      case CommandType.water:
        return 'Water Plant';
      case CommandType.toggleLight:
        return 'Toggle Light';
      case CommandType.setFanSpeed:
        return 'Set Fan Speed';
    }
  }
}
