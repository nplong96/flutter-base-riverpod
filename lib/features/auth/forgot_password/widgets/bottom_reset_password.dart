import 'package:auto_route/auto_route.dart';
import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';
import 'package:myapp/app/routers/app_router.gr.dart';
import 'package:myapp/app/widgets/buttons/primary_button.dart';
import 'package:myapp/app/widgets/input/gradient_text_field.dart';
import 'package:myapp/features/auth/forgot_password/provider/forgot_password_provider.dart';

class BottomResetPassword extends ConsumerWidget {
  final VoidCallback onSubmit;

  const BottomResetPassword({super.key, required this.onSubmit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(forgotPasswordProvider);
    return Column(
      children: [
        GradientTextField(
          hintText: 'パスワード',
          password: true,
          onChanged: (text) =>
              ref.read(forgotPasswordProvider.notifier).setNewPassword(text),
        ).paddingOnly(bottom: 16.h),
        GradientTextField(
          hintText: 'パスワード（確認用）',
          password: true,
          onChanged: (text) => ref
              .read(forgotPasswordProvider.notifier)
              .setConfirmPassword(text),
        ),
        PrimaryButton(
          disabled: state.newPassword.isEmpty || state.confirmPassword.isEmpty,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '確認',
                style: ResTextStyles().s18w700.copyWith(
                  color: ResColors().textPrimary,
                ),
              ).paddingOnly(right: 12.w),
              Icon(Icons.check, color: ResColors().textPrimary),
            ],
          ),
          onPressed: onSubmit,
        ).paddingVertical(13.h),
        SizedBox(
          height: 52.h,
          child: Center(
            child: GestureDetector(
              onTap: () async {
                final success = await ref
                    .read(forgotPasswordProvider.notifier)
                    .resetPassword();
                if (success) {
                  context.router.replace(LoginRoute());
                }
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
          ),
        ),
      ],
    );
  }
}
