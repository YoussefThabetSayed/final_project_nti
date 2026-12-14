
import 'package:final_project_nti/utilites/app_colors.dart';
import 'package:final_project_nti/utilites/theme_provider.dart';
import 'package:flutter/material.dart';


class LibraryAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final ThemeProvider themeProvider;

  const LibraryAppBar({
    super.key,
    required this.themeProvider,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: appPrimaryColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.menu_book,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'MyLibrary',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: themeProvider.changeTheme,
          icon: Icon(
            themeProvider.isDarkMode
                ? Icons.light_mode
                : Icons.dark_mode_outlined,
            color: Theme.of(context).iconTheme.color,
          ),
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}
