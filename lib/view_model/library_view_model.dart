
import 'package:final_project_nti/model/book_model.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LibraryViewModel extends ChangeNotifier {
  int currentIndex = 0;

  final List<BookModel> _books = [];

  bool isLoading = true;
  String? errorMessage;

  LibraryViewModel() {
    fetchBooks();
  }

  List<BookModel> get books => _books;

  List<BookModel> get favoriteBooks {
    return _books.where((book) => book.isFavorite).toList();
  }

  // Get books from Firestore
  Future<void> fetchBooks() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('books')
          .get();

      _books.clear();

      for (var doc in snapshot.docs) {
        _books.add(
          BookModel.fromFirestore(
            doc.data() as Map<String, dynamic>,
          ),
        );
      }
    } catch (e) {
      errorMessage = 'Failed to load books';
      debugPrint('Error loading books: $e');
    }

    isLoading = false;
    notifyListeners();
  }

  void changeTab(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void toggleFavorite(BookModel book) {
    book.isFavorite = !book.isFavorite;
    notifyListeners();
  }
}
