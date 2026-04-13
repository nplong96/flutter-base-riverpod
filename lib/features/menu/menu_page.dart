import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/base/page_effect_mixin.dart';
import 'package:myapp/app/core/extensions/double_size.dart';
import 'package:myapp/app/core/resources/res.dart';
import 'package:myapp/features/widgets/cart/cart_widget.dart';
import 'package:myapp/gen/assets.gen.dart';

class MenuPage extends ConsumerStatefulWidget {
  const MenuPage({super.key});

  @override
  ConsumerState<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends ConsumerState<MenuPage>
    with PageEffectMixin, SingleTickerProviderStateMixin {
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();
  late AnimationController _controller;

  final ValueNotifier<bool> _hideSearch = ValueNotifier(false);

  @override
  void initState() {
    super.initState();

    _sheetController.addListener(() {
      final size = _sheetController.size;

      if (size > 0.75) {
        _hideSearch.value = true;
      } else {
        _hideSearch.value = false;
      }
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _controller.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        await Future.delayed(const Duration(seconds: 3));
        _controller.reset();
        _controller.forward();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _sheetController.dispose();
    _controller.dispose();
    _hideSearch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          /// ================= BACKGROUND =================
          Column(
            children: [
              Stack(
                children: [
                  Assets.images.imgBg.image(
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                  Positioned(
                    top: 45.h,
                    left: 16.w,
                    right: 25.5.w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Assets.images.imgChipi.image(
                          width: 81.5.w,
                          height: 86.h,
                        ),
                        CartWidget(),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
            ],
          ),

          /// ================= SEARCH INPUT =================
          Positioned(
            top: 60.h,
            left: 0,
            right: 0,
            child: SafeArea(
              child: ValueListenableBuilder(
                valueListenable: _hideSearch,
                builder: (context, hide, child) {
                  return AnimatedOpacity(
                    duration: const Duration(milliseconds: 250),
                    opacity: hide ? 0 : 1,
                    child: AnimatedSlide(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      offset: hide ? const Offset(0, -0.2) : Offset.zero,
                      child: child,
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: SizedBox(
                    height: 60.h,
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: ResColors().white.withValues(alpha: 0.5),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: ResColors().yellow_200.withValues(
                                alpha: 0.25,
                              ),
                              blurRadius: 4,
                              spreadRadius: 2,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: ResColors().yellow_soft_1,
                              width: 3,
                            ),
                            borderRadius: BorderRadius.circular(DoubleSize.s10),
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: ResColors().white,
                              gradient: LinearGradient(
                                colors: [
                                  ResColors().yellow,
                                  ResColors().yellow.withValues(alpha: 0.5),
                                  ResColors().white,
                                ],
                                begin: AlignmentGeometry.topCenter,
                                end: AlignmentGeometry.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(
                                DoubleSize.s8,
                              ),
                            ),
                            padding: EdgeInsets.all(1.5),
                            child: Container(
                              decoration: BoxDecoration(
                                color: ResColors().white,
                                borderRadius: BorderRadius.circular(
                                  DoubleSize.s6,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: HPaddingSize.w8,
                                  vertical: VDoubleSize.h12,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    AnimatedBuilder(
                                      animation: _controller,
                                      builder: (context, child) {
                                        return ShaderMask(
                                          shaderCallback: (bounds) {
                                            return LinearGradient(
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                              stops: [
                                                _controller.value,
                                                _controller.value,
                                              ],
                                              colors: const [
                                                Colors.white,
                                                Colors.transparent,
                                              ],
                                            ).createShader(bounds);
                                          },
                                          blendMode: BlendMode.dstIn,
                                          child: Text(
                                            "何をお探しですか？",
                                            style: ResTextStyles().s14w400
                                                .copyWith(
                                                  color: ResColors().textLow,
                                                ),
                                          ),
                                        );
                                      },
                                    ),
                                    Assets.icons.icSearch.svg(
                                      width: 24.w,
                                      height: 24.h,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// ================= DRAGGABLE SHEET =================
          DraggableScrollableSheet(
            controller: _sheetController,
            initialChildSize: 0.72,
            minChildSize: 0.72,
            maxChildSize: 0.85,
            snap: true,
            snapSizes: const [0.72, 0.85],
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: ResColors().white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x80E1B74A),
                      offset: const Offset(0, -4),
                      blurRadius: 12,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        children: const [
                          Text("data"),
                          SizedBox(height: 16),
                          Text("data"),
                          SizedBox(height: 16),
                          Text("data"),
                          SizedBox(height: 16),
                          Text("data"),
                          SizedBox(height: 16),
                          Text("data"),
                          SizedBox(height: 400),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
