import 'package:flutter/foundation.dart';

@immutable
class RegisterState {

  const RegisterState({
    required this.isLoading,
  });

  final bool isLoading;

  // ====================== 
  // GETTERS
  // ====================== 

  bool get isIdle => !isLoading;

  // ====================== 
  // COPY
  // ====================== 

  RegisterState copyWith({
    bool? isLoading,
  }) {
    return RegisterState(
      isLoading: isLoading ?? this.isLoading,
    );
  }
}