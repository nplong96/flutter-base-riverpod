// import 'package:flutter/foundation.dart';

// @immutable
// class FCMState {
//   final bool permissionGranted;
//   final String? deviceToken;
//   final Map<String, dynamic>? lastMessage;
//   final bool openedFromNotification;

//   const FCMState({
//     this.permissionGranted = false,
//     this.deviceToken,
//     this.lastMessage,
//     this.openedFromNotification = false,
//   });

//   FCMState copyWith({
//     bool? permissionGranted,
//     String? deviceToken,
//     Map<String, dynamic>? lastMessage,
//     bool? openedFromNotification,
//   }) {
//     return FCMState(
//       permissionGranted: permissionGranted ?? this.permissionGranted,
//       deviceToken: deviceToken ?? this.deviceToken,
//       lastMessage: lastMessage ?? this.lastMessage,
//       openedFromNotification:
//           openedFromNotification ?? this.openedFromNotification,
//     );
//   }
// }
