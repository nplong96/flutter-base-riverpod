import 'package:myapp/features/auth/profile/state/profile_auth_state.dart';
import 'package:riverpod/riverpod.dart';

class ProfileAuthController extends Notifier<ProfileAuthState> {

  @override
  ProfileAuthState build() {
    return const ProfileAuthState(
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