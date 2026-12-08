import 'package:flutter/material.dart';

class SplashscreenPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFC65C0B),
              Color.fromARGB(255, 216, 149, 105),
              Color(0xFFF8F5F2),
            ],
          ),
        ),
        child: Center(
          child: Image.asset(
            'assets/icons/bookverse_logo.jpg',
            width: 150,
            height: 150,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}