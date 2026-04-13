import 'package:flutter/foundation.dart';

@immutable
class ForgotPasswordState {
  final String email;
  final bool isLoading;
  final bool isEmailValid;
  final String? errorMessage;
  final String token;
  final String otp;
  final String newPassword;
  final String confirmPassword;
  const ForgotPasswordState({
    required this.email,
    required this.isLoading,
    this.isEmailValid = false,
    this.errorMessage,
    this.token = '',
    this.otp = '',
    this.newPassword = '',
    this.confirmPassword = '',
  });

  ForgotPasswordState copyWith({
    String? email,
    bool? isLoading,
    bool? isEmailValid,
    String? errorMessage,
    String? token,
    String? otp,
    String? newPassword,
    String? confirmPassword,
  }) {
    return ForgotPasswordState(
      email: email ?? this.email,
      isLoading: isLoading ?? this.isLoading,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      errorMessage: errorMessage ?? this.errorMessage,
      token: token ?? this.token,
      otp: otp ?? this.otp,
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
    );
  }
}
