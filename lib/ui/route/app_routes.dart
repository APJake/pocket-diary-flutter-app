import 'package:flutter/widgets.dart';
import 'package:pocketdiary/ui/route/utils/app_router.dart';
import 'package:pocketdiary/ui/route/utils/app_transitions.dart';
import 'package:pocketdiary/ui/screen/entry/error_screen.dart';
import 'package:pocketdiary/ui/screen/entry/splash_screen.dart';
import 'package:pocketdiary/ui/screen/home/home_screen.dart';

class AppRoute {
  AppRoute._();

  static const String splash = "/";
  static const String home = "/home";

  static Route<dynamic> generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return appRouter(
          transition: AppTransitions.none,
          page: () => const SplashScreen(),
          settings: settings,
        );
      case home:
        return appRouter(page: () => const HomeScreen(), settings: settings);
      default:
        return appRouter(
          transition: AppTransitions.none,
          page: () => const ErrorScreen(),
          settings: settings,
        );
    }
  }
}
