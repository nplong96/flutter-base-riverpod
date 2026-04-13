import 'package:auto_route/auto_route.dart';
import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/base/base_page_mixin.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';
import 'package:myapp/app/core/extensions/double_size.dart';
import 'package:myapp/app/core/prefs/app_prefs.dart';
import 'package:myapp/app/core/resources/res.dart';
import 'package:myapp/app/routers/app_router.gr.dart';
import 'package:myapp/app/widgets/buttons/primary_button.dart';
import 'package:myapp/app/widgets/input/gradient_text_field.dart';
import 'package:myapp/features/auth/login/provider/login_provider.dart';
import 'package:myapp/features/auth/login/state/login_state.dart';
import 'package:myapp/gen/assets.gen.dart';

@RoutePage()
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage>
    with BasePageMixin, PageEffectMixin {
  @override
  String get title => 'Login';

  @override
  bool get isShowAppbar => false;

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
    ref.listen<LoginState>(loginControllerProvider, (prev, next) {
      final isFinish = prev?.isLoading == false && next.isLoading == true;

      if (isFinish) {
        ref.read(appPrefsProvider).saveToken("token");
        context.router.replace(const BottomBarRoute());
      }
    });

    // final isLoading = Provider<bool>(
    //   (ref) =>
    //       ref.watch(loginControllerProvider.select((state) => state.isLoading)),
    // );

    final errorMessage = ref.watch(
      loginControllerProvider.select((state) => state.errorMessage),
    );

    return Scaffold(
      body: Container(
        color: ResColors().white,
        child: Stack(
          alignment: AlignmentDirectional.topCenter,
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                Assets.images.imgBgLogin2.path,
                fit: BoxFit.cover,
              ),
            ),

            Positioned.fill(
              bottom: VDoubleSize.h180,
              child: Image.asset(Assets.images.imgCharacter2.path),
            ),
            Positioned(
              bottom: 0,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: Image.asset(Assets.images.imgCloud.path),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: HDoubleSize.w16,
                      ),
                      color: ResColors().white,
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        children: [
                          VDoubleSize.h16.heightBox,
                          GradientTextField(
                            hintText: 'メールアドレス',
                            errorText: 'メールアドレスが正しくありません。',
                          ),
                          VDoubleSize.h4.heightBox,
                          GradientTextField(hintText: 'パスワード', password: true),
                          if (errorMessage.isNotEmpty)
                            Padding(
                              padding: EdgeInsets.only(top: VDoubleSize.h8),
                              child: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: Text(
                                  errorMessage,
                                  style: ResTextStyles().s16w500.copyWith(
                                    color: ResColors().red_500,
                                  ),
                                ),
                              ),
                            ),
                          VDoubleSize.h12.heightBox,
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: InkWell(
                              child: Text(
                                'パスワードを忘れた方はこちら',
                                style: ResTextStyles().s16w500.copyWith(
                                  color: ResColors().primary,
                                ),
                              ),
                            ),
                          ),
                          VDoubleSize.h24.heightBox,
                          PrimaryButton(
                            child: Text('ログイン', style: ResTextStyles().s18w700),
                            height: VDoubleSize.h52,
                            onPressed: () {
                              ref
                                  .read(loginControllerProvider.notifier)
                                  .login(email: "email", password: "password");
                            },
                          ),
                          VDoubleSize.h24.heightBox,
                          Row(
                            spacing: HDoubleSize.w6,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'アカウントをお持ちでない場合は ',
                                style: ResTextStyles().s16w400,
                              ),
                              InkWell(
                                child: Text(
                                  '新規登録',
                                  style: ResTextStyles().s16w500.copyWith(
                                    color: ResColors().primary,
                                    decoration: TextDecoration.underline,
                                    decorationColor: ResColors().primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          VDoubleSize.h60.heightBox,
                        ],
                      ),
                    ),
                  ],
                ),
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
          ],
        ),
      ),
    );
  }
}
