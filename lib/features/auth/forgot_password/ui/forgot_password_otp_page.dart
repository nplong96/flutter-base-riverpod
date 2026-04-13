import 'dart:async';
import 'package:flutter/material.dart';
import 'package:myapp/features/auth/forgot_password/provider/forgot_password_provider.dart';
import 'package:myapp/gen/assets.gen.dart';
import 'package:auto_route/auto_route.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/routers/app_router.gr.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:myapp/features/auth/forgot_password/widgets/bottom_otp.dart';
import 'package:myapp/features/auth/forgot_password/widgets/bottom_reset_password.dart';

@RoutePage()
class ForgotPasswordOTPPage extends ConsumerStatefulWidget {
  const ForgotPasswordOTPPage({super.key});

  @override
  ConsumerState<ForgotPasswordOTPPage> createState() =>
      _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordOTPPage>
    with PageEffectMixin {
  bool _isReset = false;
  int _seconds = 60;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _startTimer();
  }

  @override
  void onDispose() {
    super.onDispose();
    _timer?.cancel();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() {
          _seconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  String _formatTime() {
    final minutes = _seconds ~/ 60;
    final remainingSeconds = _seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ResColors().white,
      body: SingleChildScrollView(
        child: Stack(
          alignment: AlignmentGeometry.topCenter,
          children: [
            Assets.images.imgBgForgotEmail.image(fit: BoxFit.fill),
            Positioned(
              child: Assets.images.imgCharacter1.image(
                width: MediaQuery.sizeOf(context).width,
              ),
              top: 115.h,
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
                padding: EdgeInsets.fromLTRB(16.w, 90.h, 16.w, 50.h),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(Assets.images.imgCloudBottom.path),
                    fit: BoxFit.fill,
                  ),
                ),
                child: _isReset
                    ? BottomResetPassword(
                        onSubmit: () {
                          context.router.replace(ForgotPasswordSuccessRoute());
                        },
                      )
                    : BottomOtp(
                        duration: _formatTime(),
                        showResend: _seconds == 0,
                        onSubmit: () {
                          setState(() {
                            _isReset = true;
                          });
                          // ref.read(forgotPasswordProvider.notifier).verifyOTP();
                        },
                        onResendOtp: () {
                          _seconds = 60;
                          _startTimer();
                          ref.read(forgotPasswordProvider.notifier).resendOTP();
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
