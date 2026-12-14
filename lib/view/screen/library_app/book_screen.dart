
import 'package:final_project_nti/view/screen/library_app/components/book_grid.dart';
import 'package:final_project_nti/view/screen/library_app/components/custom_header_text.dart';
import 'package:final_project_nti/view_model/library_view_model.dart';
import 'package:flutter/material.dart';

class BooksScreen extends StatelessWidget {
  final LibraryViewModel viewModel;

  const BooksScreen({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    if (viewModel.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (viewModel.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(viewModel.errorMessage!),
            ElevatedButton(
              onPressed: viewModel.fetchBooks,
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const CustomHeaderText(
            title: 'Welcome to MyLibrary',
            subtitle: 'Pick a category and enjoy reading',
          ),
          BookGrid(
            books: viewModel.books,
            viewModel: viewModel,
          ),
        ],
      ),
    );
  }
}
