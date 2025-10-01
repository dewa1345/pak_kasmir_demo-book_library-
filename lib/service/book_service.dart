import 'package:mvvm_life/models/book_model.dart';

class BookService {
    Future<List<Book>> fetchBooks() async {
      // Simulate network delay
      await Future.delayed(Duration(seconds: 2));
      // Return an empty list or mock data
      return [
        Book (title: "Art of war", author: "Sun Tzu"),
        Book (title: "The Great Gatsby", author: "F. Scott Fitzgerald"),
        Book (title: "1984", author: "George Orwell"),
      ];
    }
  }
