import 'package:material_ui/material_ui.dart';
import 'package:book_verse/theme/app_color.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<String> bookImages = [
    'assets/images/first_image.png',
    'assets/images/second_image.png',
    'assets/images/third_image.png',
  ];

  final List<String> bookTitles = [
    'This Other Eden',
    'Hamnet',
    'Mist and Fury',
    'Chamber of Secrets',
  ];

  final List<String> authors = [
    'Paul Harding',
    'Maggie O’Farrell',
    'Sarah J. Maas',
    'J.K. Rowling',
  ];

  final List<String> categories = [
    'Fiction',
    'Non-Fiction',
    'Educational',
    'Comics',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // BookVerse Header

                Row(
                  children: [
                    Image.asset(
                      'assets/icons/booklogo.jpg',
                      height: 50,
                      width: 50,
                    ),

                    const SizedBox(width: 6),

                    const Text(
                      'BookVerse',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primary,
                        fontSize: 15,
                      ),
                    ),

                    const Spacer(),

                    const Icon(
                      Icons.notifications,
                      color: AppColor.primary,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                const Text('Hello John!'),

                const SizedBox(height: 12),

                // Search Bar

                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for books...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: AppColor.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                

                // Categories

                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
