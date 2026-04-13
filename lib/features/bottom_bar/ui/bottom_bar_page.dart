import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/resources/res.dart';
import 'package:myapp/features/home/ui/home_page.dart';
import 'package:myapp/features/menu/menu_page.dart';
import 'package:myapp/features/notification/ui/notification_page.dart';
import 'package:myapp/features/user/user_page.dart';
import 'package:myapp/gen/assets.gen.dart';

@RoutePage()
class BottomBarPage extends ConsumerStatefulWidget {
  const BottomBarPage({super.key});

  @override
  ConsumerState<BottomBarPage> createState() => _BottomBarPageState();
}

class _BottomBarPageState extends ConsumerState<BottomBarPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  int _currentIndex = 0;

  static final _activeColor = ResColors().primary_400;
  static final _inactiveColor = ResColors().textLow;

  final _pages = [
    Center(child: HomePage()),
    Center(child: Container()),
    Center(child: Container()),
    Center(child: NotificationPage()),
    Center(child: UserPage()),
  ];

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).chain(CurveTween(curve: Curves.easeInOut)).animate(_controller);

    _controller.repeat(reverse: true);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Color(0x33F7AA26),
                  offset: Offset(0, 0),
                  blurRadius: 12,
                  spreadRadius: 0.5,
                ),

                BoxShadow(
                  color: Color(0x0D000000),
                  offset: Offset(0, -4),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: BottomNavigationBar(
              elevation: 0,
              backgroundColor: ResColors().white,
              currentIndex: _currentIndex,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: _activeColor,
              unselectedItemColor: _inactiveColor,
              selectedLabelStyle: ResTextStyles().s12w700,
              unselectedLabelStyle: ResTextStyles().s12w400,
              selectedFontSize: 12,
              unselectedFontSize: 12,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              items: [
                BottomNavigationBarItem(
                  icon: Assets.icons.icMenu.svg(),
                  activeIcon: Assets.icons.icMenuActive.svg(),
                  label: 'メニュー',
                  backgroundColor: ResColors().white,
                ),
                BottomNavigationBarItem(
                  icon: Assets.icons.icFavorites.svg(),
                  activeIcon: Assets.icons.icFavoritesActive.svg(),
                  label: 'お気に入り',
                  backgroundColor: ResColors().white,
                ),
                BottomNavigationBarItem(icon: SizedBox(height: 40), label: ''),
                BottomNavigationBarItem(
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Assets.icons.icBell.svg(width: 24, height: 24),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Icon(
                          Icons.circle,
                          size: 8,
                          color: ResColors().negative_500,
                        ),
                      ),
                    ],
                  ),

                  activeIcon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Assets.icons.icBellActive.svg(width: 24, height: 24),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Icon(
                          Icons.circle,
                          size: 8,
                          color: ResColors().negative_500,
                        ),
                      ),
                    ],
                  ),

                  label: '通知',
                ),
                BottomNavigationBarItem(
                  icon: Assets.icons.icUser.svg(),
                  activeIcon: Assets.icons.icUserActive.svg(),
                  label: 'プロフィール',
                  backgroundColor: ResColors().white,
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 30,
            left: MediaQuery.of(context).size.width / 2 - 45,
            child: GestureDetector(
              onTap: () {
                // Navigator scan
              },
              child: Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(Assets.images.imgBgScan.path),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Assets.icons.icBarcode.svg(width: 28, height: 28),
                    ),
                    Text(
                      "スキャン",
                      style: ResTextStyles().s12w400.copyWith(
                        color: ResColors().textLow,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
