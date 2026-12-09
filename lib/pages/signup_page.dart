import 'package:book_verse/pages/login_page.dart';
import 'package:book_verse/widgets/my_textformfileld_widget.dart';
import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const new SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController= TextEditingController();
  final TextEditingController passwordController=TextEditingController();
  final TextEditingController confirmPasswordController= TextEditingController();

  bool passwordVisible = false;
  bool confirmPasswordVisible = false;

  final _globalKey =GlobalKey<FormState>();

  @override
  void dispose(){
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Form(
            key: _globalKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 100),

                  Center(
                    child:Text('Create Account',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF302820),
                    ),
                    ) ,),

                    SizedBox(height: 4),

                    Center(
                      child: Text('Sign up to start your reading journey!',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                      ),),
                    ),

                    SizedBox(height: 72),

                    MyTextFormFieldWidget(controller: nameController, 
                    labelText: 'Full Name', 
                    errorText: 'Please enter you full name', 
                    keyboardType: TextInputType.name, 
                    prefixIcon: Icons.person,
                    ),

                    SizedBox(height: 20),

                     MyTextFormFieldWidget(
                    controller: emailController,
                    labelText: 'Email address',
                    errorText: 'Please enter your email',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email,
                  ),

                  SizedBox(height: 20),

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

                  SizedBox(height: 20),

                  MyTextFormFieldWidget(
                    controller: confirmPasswordController,
                    labelText: 'Confirm Password',
                    errorText: 'Please confirm your password',
                    keyboardType: TextInputType.text,
                    prefixIcon: Icons.lock,
                    isObscure: !confirmPasswordVisible,
                    onVisibilityToggle: () {
                      setState(() {
                        confirmPasswordVisible = !confirmPasswordVisible;
                      });
                    },
                  ),

                  SizedBox(height: 39),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_globalKey.currentState!.validate()) {
                          if (passwordController.text !=
                              confirmPasswordController.text) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Passwords do not match'),
                              ),
                            );
                          } else {
                            print('Sign Up Successful');
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF914A16),
                      ),
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Divider(color: Colors.grey),
                        ),
                          const Padding(
                            padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                            child: Text('OR'),
                            ),
                            const Expanded(
                              child: Divider(color: Colors.grey),
                              ),
                           ],
                         ),
                       ),

                       const SizedBox(height: 20),

                       SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: OutlinedButton(
                          onPressed: (){}, 
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/icons/google_logo.png',
                                height: 22,
                                width: 22,
                              
                              ),

                              const SizedBox(width: 10),
                              Text('Continue with Google',
                              style: TextStyle(
                                color: Colors.black,
                              ),),
                            ],
                          ),),
                       ),

                       SizedBox(height: 3),

                       Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Already have an account?'),
                          TextButton(onPressed: (){
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context)=> const LoginPage(),
                                ),);
                          }, 
                          child: Text('Log in',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          ),
                          ),
                        ],
                       ),
                ],
              ),
            ),
          ),
          )
        ),
    );
  }
}