import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/enums/enums.dart';
import 'package:myapp/app/widgets/toast_overlay/provider/toast_overlay_provider.dart';
import 'package:myapp/data/models/toast/toast_overlay_model.dart';
import 'package:myapp/app/core/network/provider/network_provider.dart';

@RoutePage()
class AppShellPage extends ConsumerStatefulWidget {
  const AppShellPage({super.key});

  @override
  ConsumerState<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends ConsumerState<AppShellPage>
    with WidgetsBindingObserver {
  late bool init = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<NetworkStatus>(networkProvider, (prev, next) {
      if (prev == NetworkStatus.online && next == NetworkStatus.offline) {
        ref
            .read(toastOverlayProvider.notifier)
            .show(
              ToastOverlayModel(
                message: 'インターネットに接続できません。通信環境をご確認ください。',
                status: EToastType.warning,
              ),
            );
      }

      if (prev == NetworkStatus.offline && next == NetworkStatus.online) {
        ref
            .read(toastOverlayProvider.notifier)
            .show(
              ToastOverlayModel(
                message: 'インターネットに接続されました。',
                status: EToastType.success,
              ),
            );
      }
    });
    return const AutoRouter();
  }
}
