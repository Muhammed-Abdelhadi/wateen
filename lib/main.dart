import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wateen/app/wateen_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('ar'),
      startLocale: const Locale('ar'),
      child: const WateenApp(),
    ),
  );
}
