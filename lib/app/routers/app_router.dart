import 'package:auto_route/auto_route.dart';
import 'package:myapp/app/routers/app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.material(); //.cupertino, .adaptive ..etc

  @override
  List<AutoRoute> get routes => [
    CustomRoute(
      page: SplashRoute.page,
      initial: true,
      transitionsBuilder: TransitionsBuilders.zoomIn,
      duration: const Duration(milliseconds: 300),
    ),
    CustomRoute(
      page: StartRoute.page,
      transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      duration: const Duration(milliseconds: 300),
    ),
    CustomRoute(
      page: LoginRoute.page,
      transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      duration: const Duration(milliseconds: 300),
    ),
    CustomRoute(
      page: ForgotPasswordEmailRoute.page,
      transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      duration: const Duration(milliseconds: 300),
    ),
    CustomRoute(
      page: ForgotPasswordOTPRoute.page,
      transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      duration: const Duration(milliseconds: 300),
    ),
    CustomRoute(
      page: ForgotPasswordSuccessRoute.page,
      transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
      duration: const Duration(milliseconds: 300),
    ),
    AutoRoute(
      page: AppShellRoute.page,
      children: [
        CustomRoute(
          page: BottomBarRoute.page,
          initial: true,
          transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
          duration: const Duration(milliseconds: 300),
        ),
        CustomRoute(
          page: HomeRoute.page,
          transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
          duration: const Duration(milliseconds: 300),
        ),

        //Auth
        CustomRoute(
          page: ProfileAuthRoute.page,
          transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
          duration: const Duration(milliseconds: 300),
        ),
        CustomRoute(
          page: RegisterRoute.page,
          transitionsBuilder: TransitionsBuilders.slideLeftWithFade,
          duration: const Duration(milliseconds: 300),
        ),

        // Menu Router Module
      ],
    ),
  ];
}
