
import 'package:final_project_nti/utilites/theme_provider.dart';
import 'package:final_project_nti/view/screen/library_app/book_screen.dart';
import 'package:final_project_nti/view/screen/library_app/components/custom_buttom_bar.dart';
import 'package:final_project_nti/view/screen/library_app/components/library_app_bar.dart';
import 'package:final_project_nti/view/screen/library_app/favorite_screen.dart';
import 'package:final_project_nti/view_model/library_view_model.dart';
import 'package:flutter/material.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({
    super.key,
    required this.themeProvider,
  });

  final ThemeProvider themeProvider;

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final LibraryViewModel viewModel = LibraryViewModel();

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: LibraryAppBar(
            themeProvider: widget.themeProvider,
          ),
          body: IndexedStack(
            index: viewModel.currentIndex,
            children: [
              BooksScreen(viewModel: viewModel),
              FavoriteScreen(viewModel: viewModel),
            ],
          ),
          bottomNavigationBar: CustomBottomBar(
            currentIndex: viewModel.currentIndex,
            onTap: viewModel.changeTab,
          ),
        );
      },
    );
  }
}
