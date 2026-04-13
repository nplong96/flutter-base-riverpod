import 'package:auto_route/auto_route.dart';
import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';
import 'package:myapp/app/routers/app_router.gr.dart';
import 'package:myapp/features/auth/forgot_password/provider/forgot_password_provider.dart';
import 'package:myapp/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:myapp/app/widgets/input/gradient_text_field.dart';
import 'package:myapp/app/widgets/buttons/primary_button.dart';

@RoutePage()
class ForgotPasswordEmailPage extends ConsumerStatefulWidget {
  const ForgotPasswordEmailPage({super.key});

  @override
  ConsumerState<ForgotPasswordEmailPage> createState() =>
      _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordEmailPage>
    with PageEffectMixin {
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
    final isEmailValid = ref.watch(
      forgotPasswordProvider.select((state) => state.isEmailValid),
    );
    return Scaffold(
      backgroundColor: ResColors().white,
      body: SingleChildScrollView(
        child: Stack(
          alignment: AlignmentGeometry.topCenter,
          children: [
            Assets.images.imgBgForgotEmail.image(fit: BoxFit.fill),
            Positioned.fill(
              child: Assets.images.imgCharacter1.image(
                width: MediaQuery.sizeOf(context).width,
              ),
              top: 10.h,
            ),
            SafeArea(
              child: Assets.images.imgLogo.image(
                height: 70.h,
                fit: BoxFit.fitHeight,
              ),
            ),
            Positioned(
              bottom: 0,
              child: Container(
                width: MediaQuery.sizeOf(context).width,
                padding: EdgeInsets.fromLTRB(16.w, 98.h, 16.w, 50.h),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(Assets.images.imgCloudBottom.path),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      '登録しているメールアドレスを入力する。',
                      style: ResTextStyles().s16w400.copyWith(
                        color: ResColors().textMiddle,
                      ),
                    ),
                    GradientTextField(
                      hintText: 'メールアドレス',
                      onChanged: (text) {
                        ref
                            .read(forgotPasswordProvider.notifier)
                            .onEmailChanged(text);
                      },
                    ).paddingVertical(16.h),
                    // if (!isEmailValid) ...[
                    //   Text(
                    //     'メールアドレスが正しくありません。',
                    //     style: ResTextStyles().s14w400.copyWith(
                    //       color: ResColors().red_400,
                    //     ),
                    //   ).paddingOnly(bottom: 16.h),
                    // ],
                    PrimaryButton(
                      child: Text(
                        '認証コードを送信',
                        style: ResTextStyles().s18w700.copyWith(
                          color: ResColors().textPrimary,
                        ),
                      ),
                      disabled: !isEmailValid,
                      onPressed: () async {
                        final success = await ref
                            .read(forgotPasswordProvider.notifier)
                            .forgotPassword();
                        if (success) {
                          print('success');
                          context.router.push(ForgotPasswordOTPRoute());
                        } else {
                          //TODO: Show error message
                        }
                      },
                      height: 56.h,
                    ).paddingOnly(bottom: 16.h),
                    GestureDetector(
                      onTap: () {
                        context.router.replace(LoginRoute());
                      },
                      child: Text(
                        'ログイン画面に戻る',
                        style: ResTextStyles().s16w500.copyWith(
                          color: ResColors().appPrimary_600,
                          decoration: TextDecoration.underline,
                          decorationColor: ResColors().appPrimary_600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
