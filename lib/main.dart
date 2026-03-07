import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const TacticTucApp());
}



class TacticTucApp extends StatelessWidget {
  const TacticTucApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TacticTuc',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Poppins',
      ),
      home: const SplashScreen(),
    );
  }
}