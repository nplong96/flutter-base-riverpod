import 'package:hooks_riverpod/hooks_riverpod.dart';

mixin PageEffectMixin<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  void onInit() {}
  void onDispose() {}

  @override
  void initState() {
    super.initState();
    Future.microtask(onInit);
  }

  @override
  void dispose() {
    onDispose();
    super.dispose();
  }
}
