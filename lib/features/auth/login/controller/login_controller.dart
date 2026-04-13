import 'package:myapp/features/auth/login/state/login_state.dart';
import 'package:riverpod/riverpod.dart';

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() {
    return const LoginState(
      email: '',
      password: '',
      isLoading: false,
      errorMessage: '',
    );
  }

  Future<void> login({required String email, required String password}) async {
    try {
      // TODO: call API
      await Future.delayed(const Duration(seconds: 1));

      // success
      state = state.copyWith(isLoading: true);
    } catch (e) {}
  }
}
