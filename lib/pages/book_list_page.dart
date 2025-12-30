import 'package:flutter/material.dart';
import '../models/book.dart';

class BookListPage extends StatelessWidget {
  final List<Book> books;

  const BookListPage({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Books')),
      body: books.isEmpty
          ? const Center(child: Text('No books added'))
          : ListView.builder(
              itemCount: books.length,
              itemBuilder: (_, i) {
                final book = books[i];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: const Icon(Icons.menu_book),
                    title: Text(book.title),
                    subtitle: Text('${book.author} • ${book.category}'),
                  ),
                );
              },
            ),
    );
  }
}
