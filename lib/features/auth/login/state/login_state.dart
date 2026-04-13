import 'package:flutter/foundation.dart';

@immutable
class LoginState {
  final String email;
  final String password;
  final String errorMessage;
  final bool isLoading;

  const LoginState({
    required this.email,
    required this.password,
    required this.errorMessage,
    required this.isLoading,
  });

  bool get isEmpty => email.isEmpty && password.isEmpty;

  LoginState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    String? errorMessage,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
