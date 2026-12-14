
class BookModel {
  String title;
  String author;
  String category;
  String description;
  String imageUrl;
  bool isFavorite;

  BookModel({
    required this.title,
    required this.author,
    required this.category,
    required this.description,
    required this.imageUrl,
    this.isFavorite = false,
  });

  // Convert Firestore document to BookModel
 factory BookModel.fromFirestore(Map<String, dynamic> data) {
  return BookModel(
    title: data['Title'] ?? data['title'] ?? '',
    author: data['Author'] ?? data['author'] ?? data['auth'] ?? '',
    category: data['Category'] ?? data['category'] ?? '',
    description: data['Description'] ?? data['description'] ?? '',
    imageUrl: data['ImageUrl'] ?? data['imageUrl'] ?? '',
  );
}
}
