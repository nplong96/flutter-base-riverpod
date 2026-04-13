import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/network/controller/network_controller.dart';
import 'package:myapp/app/core/network/state/network_state.dart';

final networkProvider = NotifierProvider<NetworkController, NetworkState>(
  NetworkController.new,
);
