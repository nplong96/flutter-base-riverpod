import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/base/base_page_mixin.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';

@RoutePage()
class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage>
    with BasePageMixin, PageEffectMixin {

  @override
  String get title => 'RegisterPage';

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onDispose() {
    super.onDispose();
  }

  @override
  Widget build(BuildContext context) {
    return buildPage(context);
  }

  @override
  Widget buildBody(BuildContext context) {
    return const Center(
      child: Text('do something body...'),
    );
  }
}