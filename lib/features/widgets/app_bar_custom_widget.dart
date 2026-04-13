import 'package:auto_route/auto_route.dart';
import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:myapp/app/core/extensions/double_size.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';
import 'package:myapp/gen/assets.gen.dart';

class AppBarCustomWidget extends StatelessWidget {
  const AppBarCustomWidget({
    super.key,
    this.actionsWidget,
    required this.title,
  });

  final List<Widget>? actionsWidget;
  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Stack(
        fit: StackFit.expand,
        alignment: AlignmentDirectional.topCenter,
        children: [
          Image.asset(Assets.images.imgBgHeader.path, fit: BoxFit.cover),
          SafeArea(
            child: Column(
              children: [
                VDoubleSize.h14.heightBox,
                Row(
                  children: [
                    /// Leading
                    context.router.canPop()
                        ? SizedBox(
                            width: 36,
                            child: IconButton(
                              icon: Assets.icons.icArrowLeft.svg(
                                width: 24,
                                height: 24,
                              ),
                              onPressed: () => context.router.maybePop(),
                            ),
                          )
                        : SizedBox(width: 36),

                    /// Title
                    Center(
                      child: Text(
                        title,
                        style: ResTextStyles().s18w500.copyWith(
                          color: ResColors().textPrimary,
                        ),
                      ),
                    ).expanded(),

                    /// Actions
                    actionsWidget != null
                        ? Row(children: actionsWidget!)
                        : const SizedBox(width: 36),
                  ],
                ).paddingHorizontal(16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
