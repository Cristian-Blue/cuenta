import 'package:cuenta/config/router/router_config.dart';
import 'package:cuenta/config/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRoute,
      themeMode: ThemeMode.system,
      theme: AppTheme(selectedColor: 0).themeData(),
    );
  }
}
