class Book {
  final int? id;
  final String title;
  final String author;
  final String category;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'author': author, 'category': category};
  }
}
