import 'package:final_project_nti/model/book_model.dart';
import 'package:final_project_nti/view/screen/library_app/book_details_screen.dart';
import 'package:final_project_nti/view_model/library_view_model.dart';
import 'package:flutter/material.dart';
import 'book_card.dart';

// 2 books per row (used in the Library tab and the Favorites tab)
class BookGrid extends StatelessWidget {
  final List<BookModel> books;
  final LibraryViewModel viewModel;

  const BookGrid({super.key, required this.books, required this.viewModel});

  void openDetails(BuildContext context, BookModel book) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            BookDetailsScreen(book: book, viewModel: viewModel),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // these two lines let the grid live inside SingleChildScrollView
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.79,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) {
        BookModel book = books[index];
        return BookCard(
          imageUrl: book.imageUrl,
          title: book.title,
          isFavorite: book.isFavorite,
          onTap: () => openDetails(context, book),
          onFavoriteTap: () => viewModel.toggleFavorite(book),
        );
      },
    );
  }
}