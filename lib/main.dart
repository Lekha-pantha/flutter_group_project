import 'package:flutter/material.dart';

import 'core/app_theme.dart';
import 'screens/splash/splash_page.dart';

void main() => runApp(const PoshakApp());

class PoshakApp extends StatelessWidget {
  const PoshakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Poshak',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashPage(),
    );
  }
}