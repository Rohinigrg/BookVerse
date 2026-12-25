import 'package:book_verse/models/book_model.dart';

class DashboardViewModel {
  List<BookModel> popularBooks = [
    BookModel(
      title: 'The Alchemist',
      author: 'Paulo Coelho',
      image: 'assets/images/alchemist.jpg',
      price: 450,
      category: 'Fiction',
    ),
    BookModel(
      title: 'Atomic Habits',
      author: 'James Clear',
      image: 'assets/images/atomic_habits.jpg',
      price: 600,
      category: 'Self Help',
    ),
    BookModel(
      title: 'Rich Dad Poor Dad',
      author: 'Robert Kiyosaki',
      image: 'assets/images/rich_dad.jpg',
      price: 500,
      category: 'Finance',
    ),
  ];
}