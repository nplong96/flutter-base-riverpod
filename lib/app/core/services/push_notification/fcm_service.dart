// // ignore_for_file: depend_on_referenced_packages

// import 'dart:convert';
// import 'dart:io';

// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:permission_handler/permission_handler.dart';

// import 'firebase_options.dart';
// import 'fcm_notification_delegate.dart';

// class FCMNotificationConfig {
//   FCMNotificationConfig._();

//   static late final FCMPushNotificationDelegate _delegate;

//   static final FlutterLocalNotificationsPlugin _localNotification =
//       FlutterLocalNotificationsPlugin();

//   static const AndroidNotificationChannel _androidChannel =
//       AndroidNotificationChannel(
//     'com.myapp.notification.channel',
//     'MyApp',
//     description: 'MyApp Notification Channel',
//     importance: Importance.max,
//   );

//   // ===============================
//   // INIT
//   // ===============================

//   static Future<void> init({
//     required FCMPushNotificationDelegate delegate,
//   }) async {
//     _delegate = delegate;

//     await _initFirebase();
//     await _requestPermission();
//     _setupCrashlytics();
//     await _setupLocalNotification();
//     _setupFCMListener();
//   }

//   // ===============================
//   // FIREBASE
//   // ===============================

//   static Future<void> _initFirebase() async {
//     if (Firebase.apps.isEmpty) {
//       await Firebase.initializeApp(
//         options: DefaultFirebaseOptions.currentPlatform,
//       );

//       if (kDebugMode) {
//         await FirebaseCrashlytics.instance
//             .setCrashlyticsCollectionEnabled(false);
//       }
//     }

//     FirebaseMessaging.instance.onTokenRefresh.listen(
//       _delegate.onTokenChanged,
//     );
//   }

//   // ===============================
//   // PERMISSION
//   // ===============================

//   static Future<void> _requestPermission() async {
//     if (Platform.isIOS) {
//       await FirebaseMessaging.instance.requestPermission(
//         alert: true,
//         badge: true,
//         sound: true,
//       );
//     }

//     if (Platform.isAndroid) {
//       final status = await Permission.notification.status;
//       if (status.isDenied) {
//         await Permission.notification.request();
//       }
//     }
//   }

//   // ===============================
//   // LOCAL NOTIFICATION
//   // ===============================

//   static Future<void> _setupLocalNotification() async {
//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     await _localNotification
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(_androidChannel);

//     const settings = InitializationSettings(
//       android: AndroidInitializationSettings('@mipmap/ic_launcher'),
//       iOS: DarwinInitializationSettings(),
//     );

//     await _localNotification.initialize(
//       settings,
//       onDidReceiveNotificationResponse: (response) {
//         final payload = response.payload;
//         if (payload == null || payload.isEmpty) return;

//         final data =
//             (jsonDecode(payload) as Map<String, dynamic>)['data'];
//         if (data is Map<String, dynamic>) {
//           _delegate.onOpenFromNotification(data);
//         }
//       },
//     );
//   }

//   static Future<void> _showLocalNotification(
//     RemoteMessage message,
//   ) async {
//     final notification = message.notification;
//     if (notification == null) return;

//     final androidDetails = AndroidNotificationDetails(
//       _androidChannel.id,
//       _androidChannel.name,
//       channelDescription: _androidChannel.description,
//       importance: Importance.max,
//       priority: Priority.high,
//       visibility: NotificationVisibility.public,
//     );

//     const iosDetails = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//     );

//     await _localNotification.show(
//       notification.hashCode,
//       notification.title,
//       notification.body,
//       NotificationDetails(
//         android: androidDetails,
//         iOS: iosDetails,
//       ),
//       payload: jsonEncode({'data': message.data}),
//     );
//   }

//   // ===============================
//   // FCM LISTENER
//   // ===============================

//   static void _setupFCMListener() {
//     // Foreground
//     FirebaseMessaging.onMessage.listen((message) {
//       _delegate.onForegroundMessage(message.data);

//       if (Platform.isAndroid) {
//         _showLocalNotification(message);
//       }
//     });

//     // Background → Open app
//     FirebaseMessaging.onMessageOpenedApp.listen((message) {
//       _delegate.onOpenFromNotification(message.data);
//     });
//   }

//   // ===============================
//   // CRASHLYTICS
//   // ===============================

//   static void _setupCrashlytics() {
//     FlutterError.onError =
//         FirebaseCrashlytics.instance.recordFlutterFatalError;

//     PlatformDispatcher.instance.onError = (error, stack) {
//       FirebaseCrashlytics.instance.recordError(
//         error,
//         stack,
//         fatal: true,
//       );
//       return true;
//     };
//   }

//   // ===============================
//   // UTILS
//   // ===============================

//   static Future<String?> getDeviceToken() {
//     return FirebaseMessaging.instance.getToken();
//   }
// }
