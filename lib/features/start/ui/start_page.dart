import 'package:auto_route/auto_route.dart';
import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/extensions/double_size.dart';
import 'package:myapp/app/core/resources/res.dart';
import 'package:myapp/app/routers/app_router.gr.dart';
import 'package:myapp/app/widgets/buttons/dp_button_outline.dart';
import 'package:myapp/app/widgets/buttons/primary_button.dart';
import 'package:myapp/gen/assets.gen.dart';

@RoutePage()
class StartPage extends ConsumerWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Stack(
        alignment: AlignmentDirectional.topCenter,
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              Assets.images.imgBgLogin.path,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: VDoubleSize.h45,
            child: Image.asset(
              Assets.images.imgLogo.path,
              width: HDoubleSize.w320,
              height: VDoubleSize.h70,
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: HPaddingSize.w16),
              child: Column(
                children: [
                  const Spacer(flex: 1),
                  Text('ありがとうを召し上がれ！', style: ResTextStyles().s24w700),
                  VDoubleSize.h36.heightBox,
                  PrimaryButton(
                    child: Text('新規登録', style: ResTextStyles().s18w700),
                    onPressed: () {
                      context.router.push(RegisterRoute());
                    },
                    height: VDoubleSize.h52,
                  ),
                  VDoubleSize.h8.heightBox,
                  DPButtonOutline(
                    child: Text('ログイン', style: ResTextStyles().s18w500),
                    height: VDoubleSize.h45,
                    color: ResColors().white,
                    onPressed: () {
                      context.router.push(LoginRoute());
                    },
                  ),
                  VDoubleSize.h12.heightBox,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
