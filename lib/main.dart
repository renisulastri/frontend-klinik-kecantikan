import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const KlinikKecantikanApp());
}

class KlinikKecantikanApp extends StatelessWidget {
  const KlinikKecantikanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BeautyCare Clinic',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: const Color(0xFFFFF8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8BBD0),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}