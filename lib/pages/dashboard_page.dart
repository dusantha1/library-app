import 'package:flutter/material.dart';
import '../models/book.dart';
import 'add_book_page.dart';
import 'book_list_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<Book> books = [];

  void _addBook(Book book) {
    setState(() {
      books.add(book);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Library Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.book),
                title: const Text('Total Books'),
                trailing: Text(
                  books.length.toString(),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddBookPage(onAdd: _addBook),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Book'),
            ),

            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => BookListPage(books: books)),
                );
              },
              icon: const Icon(Icons.list),
              label: const Text('View Books'),
            ),
          ],
        ),
      ),
    );
  }
}
