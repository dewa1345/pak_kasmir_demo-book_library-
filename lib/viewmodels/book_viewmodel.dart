

import 'package:flutter/foundation.dart';
import 'package:mvvm_life/service/book_service.dart';
import 'package:mvvm_life/models/book_model.dart';

class BookViewModel extends ChangeNotifier {
  final BookService _bookService = BookService();
  List<Book> _books = [
    Book(title: 'Book 1', author: 'Author 1'),
  ]; //variable books

  List<Book> get books => _books; //getter books

  Future<void> fetchBooks() async { //mengambil dari service
    _books = await _bookService.fetchBooks();
    notifyListeners();
  }

}