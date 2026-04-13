import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/features/auth/profile/controller/profile_auth_controller.dart';
import 'package:myapp/features/auth/profile/state/profile_auth_state.dart';

final profileAuthProvider =
    NotifierProvider.autoDispose<ProfileAuthController, ProfileAuthState>(
      ProfileAuthController.new,
    );
