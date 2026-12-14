
import 'package:final_project_nti/view/screen/library_app/components/book_grid.dart';
import 'package:final_project_nti/view/screen/library_app/components/custom_header_text.dart';
import 'package:final_project_nti/view/screen/library_app/components/empty_state.dart';
import 'package:final_project_nti/view_model/library_view_model.dart';
import 'package:flutter/material.dart';

// the second tab: only the books with a red heart
class FavoriteScreen extends StatelessWidget {
  final LibraryViewModel viewModel;

  const FavoriteScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    var favorites = viewModel.favoriteBooks;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const CustomHeaderText(
            title: 'Your Favorites',
            subtitle: 'The books you saved to read later',
          ),
          if (favorites.isEmpty)
            const EmptyState(message: 'No favorite books yet')
          else
            BookGrid(books: favorites, viewModel: viewModel),
        ],
      ),
    );
  }
}
