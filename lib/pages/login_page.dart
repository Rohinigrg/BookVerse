import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const new({super.key});

  @override
  State<LoginPage> createState()=> _LoginPageState();
}

class _LoginPageState extends State<LoginPage>{

  final TextEditingController emailController=
  TextEditingController();

  final TextEditingController passwordController=
  TextEditingController();

  final _globalKey=GlobalKey<FormState>();

  @override
  void dispose(){
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color.fromARGB(255, 247, 245, 243),
      body: SafeArea(
        child:Padding(padding: EdgeInsets.all(25),

        child: Form(key: _globalKey,
        
        child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Center(
               child: Image.asset(
                  'assets/icons/Reading_book.jpg',
                   height: 180,
                   width: 180,
                 ),
                ),
                
                SizedBox(height: 15),
              const Center(  
            child: Text(
              'Welcome back!',
               style: TextStyle(
               fontSize: 27,
               fontWeight: FontWeight.bold,
               color: Color.fromARGB(255, 67, 56, 45)
              ),
             ),
              ),
            SizedBox(height: 5),

          const Center(
            child:Text('Login to access your account.',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF302820),
            ),
            )
          ),

          const SizedBox(height: 35),

          const Text('Email address'),

          const SizedBox(height: 10),

          TextField(
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: 'Enter your email',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              )
            ),
          )
          ],
        ),) ),
    );
  }
