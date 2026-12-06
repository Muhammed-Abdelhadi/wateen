import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wateen/core/themes/app_theme.dart';
import 'package:wateen/core/utils/app_constants.dart';

import '../features/splash/Presentation/views/splash_view.dart';

class WateenApp extends StatelessWidget {
  const WateenApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      title: AppConstants.appName,
      home: Home(),
      theme: AppTheme.lightTheme,
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SplashView());
  }
}
