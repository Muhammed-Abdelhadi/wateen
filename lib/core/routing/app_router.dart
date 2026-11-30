import 'package:flutter/material.dart';
import 'package:wateen/core/routing/app_routes.dart';
import '../../features/splash/Presentation/views/splash_view.dart';

abstract class AppRouter {
  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splashView:
        return MaterialPageRoute(builder: (context) => SplashView());
      case AppRoutes.splashView:
        return MaterialPageRoute(builder: (context) => SplashView());
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(child: Text('No Route Found for ${settings.name}')),
          ),
        );
    }
  }
}
