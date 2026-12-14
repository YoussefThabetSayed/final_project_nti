import 'package:final_project_nti/model/book_model.dart';
import 'package:final_project_nti/utilites/app_colors.dart';
import 'package:final_project_nti/view/screen/library_app/components/custom_button.dart';
import 'package:final_project_nti/view/screen/library_app/components/info_chip.dart';
import 'package:final_project_nti/view_model/library_view_model.dart';
import 'package:flutter/material.dart';


// the page that opens when you tap on a book
class BookDetailsScreen extends StatelessWidget {
  final BookModel book;
  final LibraryViewModel viewModel;

  const BookDetailsScreen({
    super.key,
    required this.book,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    // listens to the view model, so the button changes when we tap it
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: appBackgroundColor,
          appBar: AppBar(
            backgroundColor: appBackgroundColor,
            elevation: 0,
            scrolledUnderElevation: 0,
            iconTheme: const IconThemeData(color: appDarkTextColor),
            title: const Text(
              'Book Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: appDarkTextColor,
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // the book cover
                Container(
                  width: 200,
                  height: 290,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Image.network(
                    book.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: appBorderColor,
                        child: const Icon(
                          Icons.broken_image_outlined,
                          color: appHintColor,
                          size: 50,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  book.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: appDarkTextColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'by ${book.author}',
                  style: const TextStyle(fontSize: 16, color: appGreyTextColor),
                ),
                const SizedBox(height: 14),
                InfoChip(icon: Icons.category_outlined, text: book.category),
                const SizedBox(height: 24),
                const SizedBox(
                  width: double.infinity,
                  child: Text(
                    'About this book',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: appDarkTextColor,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    book.description,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: appGreyTextColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // the button stays at the bottom
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: CustomButton(
                text: book.isFavorite
                    ? 'Remove from Favorites'
                    : 'Add to Favorites',
                onPressed: () => viewModel.toggleFavorite(book),
              ),
            ),
          ),
        );
      },
    );
  }
}