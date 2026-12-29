import 'package:material_ui/material_ui.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  Widget cartItem({
    required String image,
    required String title,
    required String author,
    required String quantity,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Image.asset(
            image,
            width: 65,
            height: 90,
            fit: BoxFit.cover,
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF805027),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Text(
                  'by $author',
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 8),

                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black12),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.remove, size: 14),
                        constraints: const BoxConstraints(
                          minWidth: 30,
                          minHeight: 25,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      Text(quantity),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.add, size: 14),
                        constraints: const BoxConstraints(
                          minWidth: 30,
                          minHeight: 25,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.delete,
              color: Colors.red,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget priceRow(String title, String price,
      {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            price,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCF9F6),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 18),
        ),
        title: const Text(
          'My Cart',
          style: TextStyle(
            color: Color(0xFF805027),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Clear all',
              style: TextStyle(
                color: Color(0xFF805027),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              cartItem(
                image: 'assets/images/first_image.png',
                title: 'This Other Eden',
                author: 'Paul Harding',
                quantity: '1',
              ),

              cartItem(
                image: 'assets/images/second_image.png',
                title: 'Mist and Furry',
                author: 'sara j maas',
                quantity: '1',
              ),

              cartItem(
                image: 'assets/images/third_image.png',
                title: 'Camber of Secrets',
                author: 'j.k Rowling',
                quantity: '1',
              ),

              const SizedBox(height: 40),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  children: [
                    priceRow('SubTotal', 'Rs 8000'),
                    priceRow('Discount', 'Rs 100'),
                    priceRow('Total', 'Rs 7900', isTotal: true),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF805027),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Proceed to Checkout',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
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
