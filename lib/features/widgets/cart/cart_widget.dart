import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';
import 'package:myapp/app/core/extensions/double_size.dart';
import 'package:myapp/app/core/resources/res_colors.dart';
import 'package:myapp/app/core/resources/res_text_styles.dart';

class CartWidget extends ConsumerStatefulWidget {
  const CartWidget({super.key});

  @override
  ConsumerState<CartWidget> createState() => _CartWidgetState();
}

class _CartWidgetState extends ConsumerState<CartWidget> with PageEffectMixin {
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
    return SizedBox(
      width: DoubleSize.s36,
      height: DoubleSize.s36,
      child: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            color: ResColors().textPrimary,
            size: 24,
          ),
          Positioned(
            top: 0,
            right: 0,
            child: ClipOval(
              child: Container(
                color: ResColors().red_400,
                width: DoubleSize.s16,
                height: DoubleSize.s16,
                child: Center(
                  child: Text(
                    "2",
                    style: ResTextStyles().s10w500.copyWith(
                      color: ResColors().white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
