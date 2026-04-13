import 'package:flutter/foundation.dart';

@immutable
class AppShellState {
  final int totalTableCallLogPending;

  const AppShellState({this.totalTableCallLogPending = 0});

  AppShellState copyWith({int? totalTableCallLogPending}) {
    return AppShellState(
      totalTableCallLogPending:
          totalTableCallLogPending ?? this.totalTableCallLogPending,
    );
  }
}
