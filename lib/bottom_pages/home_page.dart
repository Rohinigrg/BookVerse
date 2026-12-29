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

                const SizedBox(height: 20),

                // Promotional Banner

                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColor.lightBrown,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Good Books\nBetter Days',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColor.primary,
                              ),
                            ),

                            const SizedBox(height: 6),

                            const Text(
                              'Find your next favourite book.',
                              style: TextStyle(fontSize: 11),
                            ),

                            const SizedBox(height: 10),

                            ElevatedButton(
                              onPressed: () {},
                              child: const Text('Shop Now'),
                            ),
                          ],
                        ),
                      ),

                      Image.asset(
                        'assets/images/dashboard_logo.png',
                        height: 110,
                        width: 100,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Categories

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextButton(
                      onPressed: () {},
                      child: const Text('View all'),
                    ),
                  ],
                ),

                Wrap(
                  spacing: 6,
                  children: categories.map((category) {
                    return Chip(
                      label: Text(category),
                      backgroundColor: AppColor.chipColor,
                      side: BorderSide.none,
                    );
                  }).toList(),
                ),

                const SizedBox(height: 18),

                // Popular Books

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Popular Books',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextButton(
                      onPressed: () {},
                      child: const Text('See All'),
                    ),
                  ],
                ),

                SizedBox(
                  height: 190,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: bookImages.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 115,
                        margin: const EdgeInsets.only(right: 10),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              bookImages[index],
                              height: 125,
                              width: 100,
                              fit: BoxFit.cover,
                            ),

                            const SizedBox(height: 5),

                            Text(
                              bookTitles[index],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),

                            Text(
                              authors[index],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
