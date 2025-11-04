import 'package:flutter/material.dart';
import 'package:koza_sample/pages/landing.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LandingPage(),
      theme: ThemeData(
        // fontFamily: 'Optima',
        colorScheme: ColorScheme.light(
          primary: Color(0xFFCA9130),
          onPrimary: Color(0xFFFAF4EA),
          secondary: Color(0xFFFAF4EA),
          onSecondary: Color(0xFF161005),
        ),
      ),
    );
  }
}
