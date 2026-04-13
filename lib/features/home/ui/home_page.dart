import 'package:auto_route/auto_route.dart';
import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/base/base_page_mixin.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';
import 'package:myapp/app/core/enums/enums.dart';
import 'package:myapp/app/core/prefs/app_prefs.dart';
import 'package:myapp/app/core/resources/res.dart';
import 'package:myapp/app/core/resources/res_dm_text_styles.dart';
import 'package:myapp/app/core/utils/bottomsheet_ultis.dart';
import 'package:myapp/app/core/utils/dialog_ultis.dart';
import 'package:myapp/app/routers/app_router.gr.dart';
import 'package:myapp/app/widgets/input/dp_text_form_field.dart';
import 'package:myapp/app/widgets/input/verification_code_field.dart';
import 'package:myapp/app/widgets/toast_overlay/provider/toast_overlay_provider.dart';
import 'package:myapp/data/models/toast/toast_overlay_model.dart';
import 'package:myapp/gen/assets.gen.dart';
import 'package:myapp/app/widgets/buttons/dp_button_outline.dart';
import 'package:myapp/app/widgets/buttons/primary_button.dart';
import 'package:myapp/app/core/extensions/double_size.dart';

@RoutePage()
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with BasePageMixin, PageEffectMixin {
  @override
  String get title => 'HomePage';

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
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              VDoubleSize.h50.heightBox,
              Text('do something body...'),
              VDoubleSize.h50.heightBox,
              ElevatedButton(
                onPressed: () {
                  ref
                      .read(toastOverlayProvider.notifier)
                      .show(
                        ToastOverlayModel(
                          message: "Notification warning type!",
                          status: EToastType.warning,
                        ),
                      );
                },
                child: Text("Toast"),
              ),
              VDoubleSize.h16.heightBox,
              ElevatedButton(
                onPressed: () {
                  showBTS();
                },
                child: Text("Show BottomSheet"),
              ),
              VDoubleSize.h16.heightBox,
              DPButtonOutline(
                onPressed: () {},
                child: Text(
                  "Button Outline DM Sans Font",
                  style: ResDMTextStyles().s18w500.copyWith(
                    color: ResColors().textMiddle,
                  ),
                ),
              ),
              VDoubleSize.h16.heightBox,
              PrimaryButton(
                child: Text('Primary'),
                onPressed: () {},
                height: VDoubleSize.h56,
              ),
              VDoubleSize.h16.heightBox,
              PrimaryButton(
                child: Text('Disable'),
                onPressed: () {},
                disabled: true,
              ),
              VDoubleSize.h16.heightBox,
              SizedBox(
                height: VDoubleSize.h60,
                child: VerificationCodeField(onChanged: (value) => {}),
              ),
              VDoubleSize.h16.heightBox,
              ElevatedButton(
                onPressed: () {
                  showDialogAlert();
                },
                child: Text("Show Dialog Alert"),
              ),
              VDoubleSize.h16.heightBox,
              ElevatedButton(
                onPressed: () {
                  showDialogConfirm();
                },
                child: Text("Show Dialog Confirm"),
              ),
              VDoubleSize.h16.heightBox,
              DPTextFormField().paddingHorizontal(16),
              VDoubleSize.h16.heightBox,
              ElevatedButton(
                onPressed: () {
                  context.router.push(ProfileAuthRoute());
                },
                child: Text("Profile Page"),
              ),
              ElevatedButton(
                onPressed: () {
                  context.router.push(ForgotPasswordEmailRoute());
                },
                child: Text("Forgot Passwrod Page"),
              ),

              ElevatedButton(
                onPressed: () {
                  context.router.replaceAll([SplashRoute()]);
                  ref.read(appPrefsProvider).clear();
                },
                child: Text("Logout"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showBTS() {
    context.showBottomSheetAutoHeight(
      child: Row(
        children: [
          Column(
            children: [
              VDoubleSize.h32.heightBox,
              Text("data"),
              Text("data"),
              Text("data"),
              VDoubleSize.h32.heightBox,
            ],
          ),
        ],
      ).paddingAll(16),
    );
  }

  void showDialogAlert() {
    DialogUtil.showAlertDialogUlti(
      context,
      onNavigate: () {},
      title: "Alert something...",
    );
  }

  void showDialogConfirm() {
    DialogUtil.showConfirmDialogUltis(
      context,
      labelLeft: "cancel",
      labelRight: "ok",
      title: "Confirm Title",
      subTitle: "Do something...",
    );
  }
}

class PngCircleButton extends StatelessWidget {
  final double size;
  final VoidCallback? onTap;
  final Widget? child;

  const PngCircleButton({super.key, this.size = 150, this.onTap, this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: AssetImage(Assets.images.imgBgScan.path),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
