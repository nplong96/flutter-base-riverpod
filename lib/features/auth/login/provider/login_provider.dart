import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/features/auth/login/controller/login_controller.dart';
import 'package:myapp/features/auth/login/state/login_state.dart';

final loginControllerProvider = NotifierProvider.autoDispose<LoginController, LoginState>(
  LoginController.new,
);
