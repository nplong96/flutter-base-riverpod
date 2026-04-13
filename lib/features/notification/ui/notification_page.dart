import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';
import 'package:myapp/app/core/extensions/double_size.dart';
import 'package:myapp/app/core/resources/res.dart';
import 'package:myapp/features/widgets/cart/cart_widget.dart';
import 'package:myapp/features/widgets/primary_container_widget.dart';
import 'package:myapp/gen/assets.gen.dart';

class NotificationPage extends ConsumerStatefulWidget {
  const NotificationPage({super.key});

  @override
  ConsumerState<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends ConsumerState<NotificationPage>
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
    return PrimaryContainerWidget(
      title: "通知",
      actions: [CartWidget(), DoubleSize.s16.widthBox],
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsetsDirectional.all(4),
                    decoration: BoxDecoration(
                      color: ResColors().white_100,
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    child: ReadToggle(),
                  ).expanded(flex: 2),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      // Do something
                    },
                    child: Container(
                      padding: EdgeInsetsDirectional.all(DoubleSize.s4),
                      decoration: BoxDecoration(
                        color: ResColors().white_100,
                        borderRadius: BorderRadiusGeometry.circular(
                          DoubleSize.s12,
                        ),
                      ),
                      child: Container(
                        padding: EdgeInsetsDirectional.all(6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadiusGeometry.circular(
                            DoubleSize.s9,
                          ),
                          color: ResColors().white,
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1A000000), // #0000001A
                              offset: Offset(0, 1),
                              blurRadius: 3,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Assets.icons.icChecks.svg(
                          width: DoubleSize.s24,
                          height: DoubleSize.s24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              VDoubleSize.h16.heightBox,
              ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: DoubleSize.s1,
                          color: ResColors().gray_350,
                          style: BorderStyle.solid,
                        ),
                      ),
                    ),
                    child: InkWell(
                      onTap: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "今日 - 07:00",
                                style: ResTextStyles().s12w400.copyWith(
                                  color: ResColors().textPrimary,
                                ),
                              ),
                              VDoubleSize.h4.heightBox,
                              Text(
                                "2月メニューのお知らせ",
                                style: ResTextStyles().s14w500.copyWith(
                                  color: ResColors().primary_400,
                                ),
                              ).paddingOnly(left: DoubleSize.s12),
                            ],
                          ),
                          Icon(
                            Icons.circle,
                            color: ResColors().negative_500,
                            size: DoubleSize.s8,
                          ),
                        ],
                      ).paddingAll(DoubleSize.s12),
                    ),
                  );
                },
              ).expanded(),
            ],
          ).paddingAll(DoubleSize.s16).expanded(),
        ],
      ),
    );
  }
}

class ReadToggle extends StatefulWidget {
  const ReadToggle({super.key});

  @override
  State<ReadToggle> createState() => _ReadToggleState();
}

class _ReadToggleState extends State<ReadToggle> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth / 2;

        return Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              left: selectedIndex == 0 ? 0 : width,
              top: 0,
              bottom: 0,
              child: Container(
                width: width,
                decoration: BoxDecoration(
                  color: ResColors().white,
                  borderRadius: BorderRadius.circular(DoubleSize.s9),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 1),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
            ),

            Row(
              children: [
                _buildItem("既読", 0, () {
                  setState(() {
                    selectedIndex = 0;
                  });
                }),
                _buildItem("未読", 1, () {
                  setState(() {
                    selectedIndex = 1;
                  });
                }),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildItem(String title, int index, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(DoubleSize.s8),
          child: Center(
            child: Text(
              title,
              style: ResTextStyles().s14w500.copyWith(
                color: ResColors().textLow,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
