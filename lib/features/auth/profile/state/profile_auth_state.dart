import 'package:flutter/foundation.dart';

@immutable
class ProfileAuthState {

  const ProfileAuthState({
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

  ProfileAuthState copyWith({
    bool? isLoading,
  }) {
    return ProfileAuthState(
      isLoading: isLoading ?? this.isLoading,
    );
  }
}