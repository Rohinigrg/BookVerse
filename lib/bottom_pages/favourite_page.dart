import 'package:book_verse/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class FavouritePage extends StatelessWidget {
  FavouritePage({super.key});

  final List<String> bookImages = [
    'assets/images/first_image.png',
    'assets/images/second_image.png',
    'assets/images/third_image.png',
  ];

  final List<String> bookTitles = [
    'This Other Eden',
    'Hamnet',
    'Mist and Fury',
  ];

  final List<String> authors = [
    'Paul Harding',
    'Maggie O’Farrell',
    'Sarah J. Maas',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.background,
        elevation: 0,
        title: const Text(
          'My Favourite',
          style: TextStyle(
            color: AppColor.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Expanded(
              child: ListView.builder(
                itemCount: bookImages.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: AppColor.white,
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 15),

                    child: Padding(
                      padding: const EdgeInsets.all(10),

                      child: Row(
                        children: [
                          // Book Image

                          Image.asset(
                            bookImages[index],
                            height: 110,
                            width: 80,
                            fit: BoxFit.cover,
                          ),

                          const SizedBox(width: 15),

                          // Book Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  bookTitles[index],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: AppColor.primary,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  authors[index],
                                  style: const TextStyle(
                                    color: AppColor.grey,
                                    fontSize: 12,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                ElevatedButton(
                                  onPressed: () {},
                                  child: const Text('Add to Cart'),
                                ),
                              ],
                            ),
                          ),

                          // Favourite Icon
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.favorite,
                              color: AppColor.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}