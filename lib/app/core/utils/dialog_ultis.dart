import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:myapp/app/core/extensions/double_size.dart';
import 'package:myapp/app/core/extensions/string_ext.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';
import 'package:myapp/app/widgets/buttons/dp_button_outline.dart';
import 'package:myapp/app/widgets/buttons/dp_button.dart';

abstract class DialogUtil {
  static Future<void> showAlertDialogUlti(
    BuildContext context, {
    required Function onNavigate,
    required String title,
    String? subTitle,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: ResColors().white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: EdgeInsets.all(16),
          actionsAlignment: MainAxisAlignment.center,
          actionsPadding: EdgeInsets.fromLTRB(16, 16, 16, 24),
          titlePadding: EdgeInsets.fromLTRB(12, 12, 12, 0),
          buttonPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.symmetric(horizontal: 20),

          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline_rounded, size: 60),
                VDoubleSize.h24.heightBox,
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: ResTextStyles().s16w500.copyWith(
                    color: ResColors().gray_900,
                  ),
                ),
                Visibility(
                  visible: subTitle.toContent.isNotEmpty,
                  child: Text(
                    subTitle.toContent,
                    textAlign: TextAlign.center,
                    style: ResTextStyles().s14w500.copyWith(
                      color: ResColors().gray_500,
                    ),
                  ),
                ).paddingOnly(top: 4),
                VDoubleSize.h40.heightBox,
                DpButton(
                  height: 50,
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    onNavigate();
                  },
                  child: Text(
                    '詳細へ',
                    style: ResTextStyles().s16w500.copyWith(
                      color: ResColors().white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<void> showConfirmDialogUltis(
    BuildContext context, {
    required String labelLeft,
    required String labelRight,
    Function? onActionLeft,
    Function? onActionRight,
    bool? isButtonRed,
    required String title,
    String? subTitle,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: ResColors().white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: EdgeInsets.all(16),
          actionsAlignment: MainAxisAlignment.center,
          actionsPadding: EdgeInsets.fromLTRB(16, 16, 16, 24),
          titlePadding: EdgeInsets.fromLTRB(12, 12, 12, 0),
          buttonPadding: EdgeInsets.zero,
          insetPadding: EdgeInsets.symmetric(horizontal: 16),
          content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: ResTextStyles().s16w500.copyWith(
                    color: ResColors().gray_900,
                  ),
                ),
                Visibility(
                  visible: subTitle.toContent.isNotEmpty,
                  child: Text(
                    subTitle.toContent,
                    textAlign: TextAlign.center,
                    style: ResTextStyles().s14w500.copyWith(
                      color: ResColors().gray_800,
                    ),
                  ),
                ).paddingOnly(top: 4),
                VDoubleSize.h24.heightBox,
                Row(
                  children: [
                    DPButtonOutline(
                      height: 50,
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                        if (onActionLeft != null) {
                          onActionLeft();
                        }
                      },
                      child: Text(
                        labelLeft,
                        style: ResTextStyles().s16w500.copyWith(
                          color: ResColors().gray_900,
                        ),
                      ),
                    ).expanded(),
                    16.widthBox,
                    DpButton(
                      color: isButtonRed == true
                          ? ResColors().red_500
                          : ResColors().orange_500,
                      height: 50,
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                        if (onActionRight != null) {
                          onActionRight();
                        }
                      },
                      child: Text(
                        labelRight,
                        style: ResTextStyles().s16w500.copyWith(
                          color: ResColors().white,
                        ),
                      ),
                    ).expanded(),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
