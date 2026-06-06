import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const SushimanApp());
}

class SushimanApp extends StatelessWidget {
  const SushimanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sushiman',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB5353A),
          primary: const Color(0xFFB5353A),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
