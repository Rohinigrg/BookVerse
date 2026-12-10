import 'package:book_verse/pages/splashscreen_page.dart';
import 'package:book_verse/pages/userdashboard_page.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashscreenPage(),
    );
  }
}