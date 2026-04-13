import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';
import 'package:myapp/app/widgets/buttons/primary_button.dart';
import 'package:myapp/app/widgets/input/verification_code_field.dart';
import 'package:myapp/features/auth/forgot_password/provider/forgot_password_provider.dart';

class BottomOtp extends ConsumerWidget {
  final String duration;
  final VoidCallback onSubmit;
  final VoidCallback onResendOtp;
  final bool showResend;

  const BottomOtp({
    super.key,
    required this.duration,
    required this.onResendOtp,
    required this.onSubmit,
    this.showResend = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final otp = ref.watch(forgotPasswordProvider.select((state) => state.otp));
    return Column(
      children: [
        Text(
          '認証コードを入力してください。',
          style: ResTextStyles().s20w500.copyWith(
            color: ResColors().textPrimary,
          ),
        ),
        Text(
          'パスワード再設定用メールを送信しました\nメールをご確認ください。',
          textAlign: TextAlign.center,
          style: ResTextStyles().s14w400.copyWith(color: ResColors().textLow),
        ).paddingVertical(16.h),
        SizedBox(
          height: 60.h,
          child: VerificationCodeField(
            onChanged: (value) =>
                ref.read(forgotPasswordProvider.notifier).setOTP(value),
          ),
        ),
        PrimaryButton(
          disabled: otp.length < 4,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '確認',
                style: ResTextStyles().s18w500.copyWith(
                  color: ResColors().textMiddle,
                ),
              ).paddingOnly(right: 12.w),
              Icon(Icons.arrow_forward, color: ResColors().textMiddle),
            ],
          ),
          onPressed: onSubmit,
        ).paddingVertical(16.h),

        SizedBox(
          height: 52.h,
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '認証コードの再送信まで：',
                  style: ResTextStyles().s16w400.copyWith(
                    color: ResColors().textMiddle,
                  ),
                ).paddingOnly(right: 8.w),
                GestureDetector(
                  onTap: showResend ? onResendOtp : null,
                  child: Text(
                    showResend ? '再送信' : duration,
                    style: ResTextStyles().s16w500.copyWith(
                      color: ResColors().appPrimary_600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
