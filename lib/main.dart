import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const VimanApp());
}

class VimanApp extends StatelessWidget {
  const VimanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Viman App',
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const SizedBox.shrink(),
        '/decision-tree': (context) => const SizedBox.shrink(),
      },
    );
  }
}
