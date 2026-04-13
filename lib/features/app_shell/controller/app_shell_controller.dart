import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/features/app_shell/state/app_shell_state.dart';
import 'package:myapp/features/app_shell/state/vibration_state.dart';
import 'package:vibration/vibration.dart';

class AppShellController extends Notifier<AppShellState> {
  @override
  AppShellState build() {
    return const AppShellState();
  }

  //Table Call Log
  void decrease() {
    if (state.totalTableCallLogPending <= 1) {
      state = state.copyWith(totalTableCallLogPending: 0);
    } else {
      state = state.copyWith(
        totalTableCallLogPending: state.totalTableCallLogPending - 1,
      );
    }
  }

  void increase() {
    state = state.copyWith(
      totalTableCallLogPending: state.totalTableCallLogPending + 1,
    );
  }

  void clear() {
    state = state.copyWith(totalTableCallLogPending: 0);
  }
}

class VibrationNotifier extends Notifier<VibrationState> {
  @override
  VibrationState build() {
    return VibrationState.idle;
  }

  Future<void> success() async {
    state = VibrationState.success;
    Vibration.vibrate(pattern: [0, 300, 150, 300]);
    _reset();
  }

  void _reset() {
    state = VibrationState.idle;
  }
}
