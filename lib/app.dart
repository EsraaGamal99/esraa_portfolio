import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:esraa_portfolio/core/routing/routes.dart';
import 'core/routing/app_router.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';

class EsraaPortfolio extends StatelessWidget {
  final AppRouter appRouter;
  const EsraaPortfolio({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      theme: AppTheme.light,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      onGenerateRoute: appRouter.generateRoute,
      initialRoute: Routes.portfolioScreen,
    );
  }
}
