import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/features/app_shell/controller/app_shell_controller.dart';
import 'package:myapp/features/app_shell/state/app_shell_state.dart';
import 'package:myapp/features/app_shell/state/vibration_state.dart';

final tableCallLogPendingProvider =
    NotifierProvider<AppShellController, AppShellState>(AppShellController.new);

final vibrationProvider = NotifierProvider<VibrationNotifier, VibrationState>(
  VibrationNotifier.new,
);
