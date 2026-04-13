// class FCMController extends Notifier<FCMState> {
//   late final FCMService _service;

//   @override
//   FCMState build() {
//     _service = ref.read(fcmServiceProvider);
//     _init();
//     return const FCMState();
//   }

//   Future<void> _init() async {
//     await _service.init();
//     await _service.requestPermission();

//     final token = await _service.getToken();
//     state = state.copyWith(
//       permissionGranted: true,
//       deviceToken: token,
//     );

//     _listenForeground();
//     _listenOpened();
//     _handleInitialMessage();
//   }

//   void _listenForeground() {
//     _service.onMessage().listen((message) {
//       state = state.copyWith(
//         lastMessage: message.data,
//       );
//     });
//   }

//   void _listenOpened() {
//     _service.onMessageOpenedApp().listen((message) {
//       state = state.copyWith(
//         lastMessage: message.data,
//         openedFromNotification: true,
//       );
//     });
//   }

//   Future<void> _handleInitialMessage() async {
//     final message = await _service.getInitialMessage();
//     if (message != null) {
//       state = state.copyWith(
//         lastMessage: message.data,
//         openedFromNotification: true,
//       );
//     }
//   }
// }
