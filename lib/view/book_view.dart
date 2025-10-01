




import 'package:flutter/material.dart';
import 'package:mvvm_life/viewmodels/book_viewmodel.dart';
import 'package:provider/provider.dart';


class BookView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bookViewModel = Provider.of<BookViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Jualan buku'),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: bookViewModel.books.length,
          itemBuilder: (context, index) {
            final book = bookViewModel.books[index];
            return ListTile(
              title: Text(book.title),
              subtitle: Text(book.author),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          bookViewModel.fetchBooks();
          // Add your action here
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

