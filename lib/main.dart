import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Firebase init deferred or offline: $e");
  }
  runApp(const VimanApp());
}

class VimanApp extends StatelessWidget {
  const VimanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VIMAN',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const LoginScreen(), 
    );
  }
}