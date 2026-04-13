import 'package:auto_route/auto_route.dart';
import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';
import 'package:myapp/app/routers/app_router.gr.dart';
import 'package:myapp/app/widgets/buttons/primary_button.dart';
import 'package:myapp/gen/assets.gen.dart';

@RoutePage()
class ForgotPasswordSuccessPage extends ConsumerWidget {
  const ForgotPasswordSuccessPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Stack(
        alignment: AlignmentGeometry.topCenter,
        children: [
          Assets.images.imgBgForgotSuccess.image(fit: BoxFit.fill),
          Positioned.fill(
            child: Assets.images.imgChildFull.image(
              width: MediaQuery.sizeOf(context).width,
            ),
          ),
          SafeArea(
            child: Assets.images.imgLogo.image(
              height: 70.h,
              fit: BoxFit.fitHeight,
            ),
          ),
          Positioned(
            bottom: 0,
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width,
              child: Column(
                children: [
                  SizedBox(
                    height: 48.h,
                    child: Text(
                      'パスワードリセットに成功しました。',
                      style: ResTextStyles().s20w700.copyWith(
                        color: ResColors().textPrimary,
                      ),
                    ),
                  ),
                  PrimaryButton(
                    onPressed: () {
                      context.router.push(LoginRoute());
                    },
                    child: Text(
                      'ホーム画面へ',
                      style: ResTextStyles().s18w700.copyWith(
                        color: ResColors().textPrimary,
                      ),
                    ),
                  ).paddingOnly(top: 16.h, bottom: 50.h),
                ],
              ).paddingHorizontal(16.w),
            ),
          ),
        ],
      ),
    );
  }
}
