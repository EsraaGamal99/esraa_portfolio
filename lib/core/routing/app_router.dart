import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:esraa_portfolio/core/di/dependency_injection.dart';
import 'package:esraa_portfolio/features/portfolio/data/models/project_model.dart';
import 'package:esraa_portfolio/features/portfolio/presentation/cubit/portfolio_cubit.dart';
import 'package:esraa_portfolio/features/portfolio/presentation/screens/portfolio_screen.dart';
import 'package:esraa_portfolio/features/portfolio/presentation/screens/project_details_screen.dart';
import '../routing/routes.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.portfolioScreen:
        return _createRoute(BlocProvider(
          create: (context) =>
              PortfolioCubit(portfolioRepo: sl())..getPortfolio(),
          child: const PortfolioScreen(),
        ));

      case Routes.projectDetailsScreen:
        final args = settings.arguments as Map<String, dynamic>;
        final project = args['project'] as ProjectModel;
        return _createRoute(ProjectDetailsScreen(project: project));

      default:
        return null;
    }
  }

  PageRouteBuilder _createRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }
}
