import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pocketdiary/ui/route/app_routes.dart';
import 'package:pocketdiary/ui/utils/analytics_observer.dart';
import 'package:pocketdiary/ui/utils/theme_data.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pocket Diary',
      theme: GlobalThemData.lightThemeData,
      darkTheme: GlobalThemData.darkThemeData,
      initialRoute: AppRoute.splash,
      onGenerateRoute: AppRoute.generateRoutes,
      navigatorObservers: [AnalyticsObserver()],
    );
  }
}
