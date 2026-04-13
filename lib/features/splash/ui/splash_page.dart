import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/prefs/app_prefs.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/routers/app_router.gr.dart';

@RoutePage()
class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {});

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final token = ref.read(appPrefsProvider).token;
      Future.delayed(const Duration(milliseconds: 300), () {
        if (token != null && token.isNotEmpty) {
          context.router.replaceAll([AppShellRoute()]);
        } else {
          context.router.replaceAll([StartRoute()]);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Container(color: ResColors().primary_400));
  }
}
