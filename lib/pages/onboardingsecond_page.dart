import 'package:material_ui/material_ui.dart';

class OnboardingsecondPage extends StatelessWidget {
  const OnboardingsecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icons/newexplore.jpg',
              width: 320,
              height: 290,
              fit: BoxFit.contain,
            ),

            const Text(
              'Explore Different Books',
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
                'Explore Fiction, Fantasy, Mystery, Thriller and Romance books.',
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
  }}