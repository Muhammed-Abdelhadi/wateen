import 'package:flutter/material.dart';

import '../features/splash/Presentation/views/splash_view.dart';

class WateenApp extends StatelessWidget {
  const WateenApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Wateen', home: Home());
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashView(),
    );
  }
}