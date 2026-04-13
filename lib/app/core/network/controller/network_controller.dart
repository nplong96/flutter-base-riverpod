import 'dart:async';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:myapp/app/core/enums/enums.dart';
import 'package:riverpod/riverpod.dart';

class NetworkController extends Notifier<NetworkStatus> {
  StreamSubscription<InternetConnectionStatus>? _sub;

  @override
  NetworkStatus build() {
    _sub ??= InternetConnectionChecker().onStatusChange.listen(_onChanged);

    ref.onDispose(() {
      _sub?.cancel();
      _sub = null;
    });

    return stateOrNull ?? NetworkStatus.unknown;
  }

  void _onChanged(InternetConnectionStatus status) {
    state = status == InternetConnectionStatus.connected
        ? NetworkStatus.online
        : NetworkStatus.offline;
  }
}
