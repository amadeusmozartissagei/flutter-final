/// Model class representing a Book entity
class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final String category;
  final double rating;
  final int pages;
  final String publishYear;
  final String coverColor;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.category,
    required this.rating,
    required this.pages,
    required this.publishYear,
    required this.coverColor,
  });
}

