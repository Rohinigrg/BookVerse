
import 'package:book_verse/pages/onboardingsecond_page.dart';
import 'package:book_verse/pages/onboardingthird_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:book_verse/pages/login_page.dart';

class OnboardingFirstPage extends StatefulWidget {
  const OnboardingFirstPage({super.key});

  @override
  State<OnboardingFirstPage> createState() =>
      _OnboardingFirstPageState();
}

class _OnboardingFirstPageState extends State<OnboardingFirstPage> {
  final PageController pageController = PageController();

  int currentPage = 0;

  void nextPage() {
    if (currentPage < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
      );
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                children: const [
                  OnboardingFirstContent(),
                  OnboardingsecondPage(),
                  OnboardingthirdPage(),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => Container(
                  margin: const EdgeInsets.all(5),
                  width: currentPage == index ? 20 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? const Color(0xFF914A16)
                        : Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: nextPage,
              child: Text(
                currentPage == 2 ? 'Get Started' : 'Next',
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class OnboardingFirstContent extends StatelessWidget {
  const OnboardingFirstContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/icons/readingbook.jpg',
                width: 320,
                height: 250,
              ),
              const Text(
                'Welcome to BookVerse',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 70, 60, 53),
                ),
              ),
              const SizedBox(height: 18),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  'Discover your next favourite book and enjoy reading.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: Color.fromARGB(255, 81, 79, 78)
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
