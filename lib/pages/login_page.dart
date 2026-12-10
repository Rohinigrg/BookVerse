import 'package:book_verse/pages/signup_page.dart';
import 'package:book_verse/pages/userdashboard_page.dart';
import 'package:book_verse/widgets/my_textformfileld_widget.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState()=> _LoginPageState();
}

class _LoginPageState extends State<LoginPage>{

  final TextEditingController emailController=
  TextEditingController();

  final TextEditingController passwordController=
  TextEditingController();

  final _globalKey=GlobalKey<FormState>();

  bool passwordVisible = false;

  @override
  void dispose(){
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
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

          MyTextFormFieldWidget(
            controller: emailController, 
            labelText: 'Email address', 
            errorText: 'Please enter your email', 
            keyboardType: TextInputType.emailAddress, 
            prefixIcon: Icons.email,
            ),

            const SizedBox(height: 20),

            MyTextFormFieldWidget(
              controller: passwordController,
              labelText: 'Password',
              errorText: 'Please enter your password',
              keyboardType: TextInputType.text,
              prefixIcon: Icons.lock,
              isObscure: !passwordVisible,
              onVisibilityToggle: () {
                setState(() {
                  passwordVisible = !passwordVisible;
                });
              },
            ),

              // Forgot Password
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                 onPressed: () {},
                 child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Color.fromARGB(255, 118, 57, 14),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 15),

                  // Login button
                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton(
                      onPressed: () {
                        if (_globalKey.currentState!.validate()) {
                         Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const UserdashboardPage(),
                          ),);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 113, 56, 14),
                      ),

                      child: const Text('Log in',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17

                      ),),
                    ),
                  ),

                  const SizedBox(height: 13),

                  Padding(
                    padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Divider(color: Colors.grey),
                          ),
                          const Padding(
                            padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                            child: Text(
                              'OR',
                              style: TextStyle(color: Colors.black),
                            ),
                            ),
                            const Expanded(child: Divider(color: Colors.grey),
                            ),
                        ],
                      ),
                  ),

                  const SizedBox(height: 10),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(onPressed: (){}, 
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/google_logo.png',
                          height: 22,
                          width: 22, 
                    ),
                    Text(
                      'Continue with Google',
                      style: TextStyle(
                        color: Color(0xFF302820),
                        fontSize: 17
                      ),
                    ),
                    ],
                    ),
                  ),
                  ),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account?"),

                      TextButton(onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage.SignupPage(),
                          ),
                        );
                      }, 
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          color:Color.fromARGB(255, 101, 49, 12),
                          fontWeight: FontWeight.bold,  
                        ),
                      ),
                      ),
                    ],
                  ),
                ],
              ),
            ) 
          ),
        ),
      ),
    );
  }
}
