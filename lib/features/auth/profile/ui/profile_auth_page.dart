import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/base/base_page_mixin.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';
import 'package:myapp/app/routers/app_router.gr.dart';

@RoutePage()
class ProfileAuthPage extends ConsumerStatefulWidget {
  const ProfileAuthPage({super.key});

  @override
  ConsumerState<ProfileAuthPage> createState() => _ProfileAuthPageState();
}

class _ProfileAuthPageState extends ConsumerState<ProfileAuthPage>
    with BasePageMixin, PageEffectMixin {
  @override
  String get title => 'ProfileAuthPage';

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
    // Get State Data...

    return Center(
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              context.router.push(RegisterRoute());
            },
            child: Text("Register Page"),
          ),
        ],
      ),
    );
  }
}
