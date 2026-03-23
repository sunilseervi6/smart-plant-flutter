import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/bottom_nav_bar.dart';

class SmartPlantApp extends StatelessWidget {
  const SmartPlantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Plant That Talks',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainShell(),
    );
  }
}
