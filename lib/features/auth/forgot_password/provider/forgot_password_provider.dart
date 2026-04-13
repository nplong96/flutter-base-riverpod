import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/features/auth/forgot_password/controller/forgot_password_controller.dart';
import 'package:myapp/features/auth/forgot_password/state/forgot_password_state.dart';

final forgotPasswordProvider =
    NotifierProvider<ForgotPasswordController, ForgotPasswordState>(
      ForgotPasswordController.new,
    );
