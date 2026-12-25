import 'package:book_verse/pages/onboardingfirst_page.dart';
import 'package:material_ui/material_ui.dart';

class SplashscreenPage extends StatefulWidget {
  const SplashscreenPage({super.key});

  @override
  State<SplashscreenPage> createState() => _SplashscreenPageState();
}

class _SplashscreenPageState extends State<SplashscreenPage> {

  @override
  void initState(){
    super.initState();

    Future.delayed(const Duration(seconds: 4),(){
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const OnboardingFirstPage(),
          ),
        );
    });
  }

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