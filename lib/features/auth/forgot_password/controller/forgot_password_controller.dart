import 'package:dio/dio.dart';
import 'package:myapp/data/models/auth/forgot_password/forgot_password_request.dart';
import 'package:myapp/data/models/auth/forgot_password/reset_password_request.dart';
import 'package:myapp/data/models/auth/forgot_password/verity_otp_request.dart';
import 'package:myapp/data/repositories/provider/repository_provider.dart';
import 'package:myapp/features/auth/forgot_password/state/forgot_password_state.dart';
import 'package:riverpod/riverpod.dart';

class ForgotPasswordController extends Notifier<ForgotPasswordState> {
  @override
  ForgotPasswordState build() {
    return const ForgotPasswordState(email: '', isLoading: false);
  }

  void onEmailChanged(String email) {
    state = state.copyWith(email: email, isEmailValid: _isValidEmail(email));
  }

  void setOTP(String otp) {
    state = state.copyWith(otp: otp);
  }

  void setNewPassword(String newPassword) {
    state = state.copyWith(newPassword: newPassword);
  }

  void setConfirmPassword(String confirmPassword) {
    state = state.copyWith(confirmPassword: confirmPassword);
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  Future<bool> forgotPassword() async {
    try {
      state = state.copyWith(isLoading: true);

      final repository = ref.read(repositoryProvider);
      await repository.forgotPassword(
        ForgotPasswordRequest(email: state.email),
      );

      state = state.copyWith(isLoading: false, errorMessage: null);
      return true;
    } catch (e) {
      String errMsg = 'ログインに失敗しました';
      if (e is DioException) {
        errMsg = e.response?.data?['message'] ?? errMsg;
      }
      state = state.copyWith(isLoading: false, errorMessage: errMsg);
      return false;
    }
  }

  Future<bool> resendOTP() async {
    try {
      final repository = ref.read(repositoryProvider);
      await repository.resendOTP(ForgotPasswordRequest(email: state.email));

      return true;
    } catch (e) {
      String errMsg = 'ログインに失敗しました';
      if (e is DioException) {
        errMsg = e.response?.data?['message'] ?? errMsg;
      }
      print(errMsg);
      state = state.copyWith(errorMessage: errMsg);
      return false;
    }
  }

  Future<bool> verifyOTP() async {
    try {
      state = state.copyWith(isLoading: true);

      final repository = ref.read(repositoryProvider);
      final response = await repository.forgotPasswordVerifyOTP(
        VerityOtpRequest(email: state.email, otp: state.otp),
      );

      state = state.copyWith(
        isLoading: false,
        errorMessage: null,
        token: response.token,
      );
      return true;
    } catch (e) {
      String errMsg = 'ログインに失敗しました';
      if (e is DioException) {
        errMsg = e.response?.data?['message'] ?? errMsg;
      }
      state = state.copyWith(isLoading: false, errorMessage: errMsg);
      return false;
    }
  }

  Future<bool> resetPassword() async {
    try {
      state = state.copyWith(isLoading: true);

      final repository = ref.read(repositoryProvider);
      await repository.forgotPasswordReset(
        ResetPasswordRequest(
          token: state.token,
          newPassword: state.newPassword,
        ),
      );

      state = state.copyWith(isLoading: false, errorMessage: null);
      return true;
    } catch (e) {
      String errMsg = 'ログインに失敗しました';
      if (e is DioException) {
        errMsg = e.response?.data?['message'] ?? errMsg;
      }
      state = state.copyWith(isLoading: false, errorMessage: errMsg);
      return false;
    }
  }
}
