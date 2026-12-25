import 'package:material_ui/material_ui.dart';

class OnboardingthirdPage extends StatelessWidget {
  const OnboardingthirdPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icons/delivery.jpg',
              width: 320,
              height: 290,
              fit: BoxFit.contain,
            ),

            const Text(
              'Shop Books from Home',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF914A16),
              ),
            ),

            const SizedBox(height: 15),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                'Find and purchase your favourite books easily from home.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Color.fromARGB(255, 81, 79, 78)

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}