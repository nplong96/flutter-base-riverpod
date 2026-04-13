import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/features/auth/register/state/register_state.dart';

class RegisterController extends Notifier<RegisterState> {

  @override
  RegisterState build() {
    return const RegisterState(
      isLoading: false,
    );
  }

  // ====================== 
  // ACTIONS
  // ====================== 

  Future<void> action() async {
    if (state.isLoading) return;

    try {
      state = state.copyWith(isLoading: true);

      // TODO: call API
      await Future.delayed(const Duration(seconds: 1));

      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }
}