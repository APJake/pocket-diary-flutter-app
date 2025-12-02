import 'package:flutter/material.dart';
import 'package:pocketdiary/core/app_constants.dart';
import 'package:pocketdiary/ui/route/app_routes.dart';
import 'package:pocketdiary/ui/utils/context_extensions.dart';
import 'package:pocketdiary/ui/utils/nav_extensions.dart';
import 'package:pocketdiary/ui/utils/number_extensions.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2)).then((_) {
      if (!context.mounted) return;
      context.navigateReplace(AppRoute.home);
    });
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: Image.asset(AppConstants.mainLogo),
            ),
            50.verticle(),
            Text(
              "Track your expense",
              style: context.theme.textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
