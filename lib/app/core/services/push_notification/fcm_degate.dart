abstract class FCMPushNotificationDelegate {
  void onSaveDeviceToken(String token);

  void onRefreshDeviceToken(String token);

  void onMessageOpenedApp(
    Map<String, dynamic> data,
    void Function(int actionId) onCompleted,
  );

  void onSetStatusNotification(
    Map<String, dynamic> data,
    void Function(int actionId) onCompleted,
  );
}

class FCMPushNotificationAction implements FCMPushNotificationDelegate {
  @override
  void onSaveDeviceToken(String token) {
    if (token.isEmpty) return;
  }

  @override
  void onRefreshDeviceToken(String token) {
    if (token.isEmpty) return;
  }

  @override
  void onMessageOpenedApp(
    Map<String, dynamic> data,
    void Function(int actionId) onCompleted,
  ) {
    final type = data['type'];
    final id = int.tryParse(data['id']?.toString() ?? '');

    if (type == null || id == null) return;

    switch (type) {
      case 'other':
        onCompleted(id);
        break;
      default:
        break;
    }
  }

  @override
  void onSetStatusNotification(
    Map<String, dynamic> data,
    void Function(int actionId) onCompleted,
  ) {
    final id = int.tryParse(data['id']?.toString() ?? '');
    if (id == null) return;
    onCompleted(id);
  }
}
