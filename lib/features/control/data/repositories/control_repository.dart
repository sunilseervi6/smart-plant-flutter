import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/control_command.dart';

class ControlRepository {
  Future<ControlCommand> sendCommand(ControlCommand command) async {
    // Simulate API call with delay
    await Future.delayed(AppConstants.simulatedApiDelay);

    // Simulate 95% success rate
    final isSuccess = DateTime.now().millisecond % 20 != 0;

    return ControlCommand(
      type: command.type,
      value: command.value,
      sentAt: command.sentAt,
      status: isSuccess ? CommandStatus.success : CommandStatus.failed,
    );
  }
}
