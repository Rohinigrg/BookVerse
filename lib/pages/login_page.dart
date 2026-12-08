import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color.fromARGB(255, 248, 238, 229),
      body: SafeArea(
        child:Padding(padding: EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Text('Welcome back!',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 67, 56, 45)
            ),
            ),
            SizedBox(height: 10),

            Text('Login to continue your bookverse journey.',
            style: TextStyle(
              color: Color(0xFF302820),
            ),
            )
          ],
        ),) ),
    );
  }
}