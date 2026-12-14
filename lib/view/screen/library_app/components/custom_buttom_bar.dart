
import 'package:final_project_nti/utilites/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,

      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      selectedItemColor: appPrimaryColor,

      unselectedItemColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),

      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
      ),

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.menu_book_outlined),
          activeIcon: Icon(Icons.menu_book),
          label: 'Library',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          activeIcon: Icon(Icons.favorite),
          label: 'Favorites',
        ),
      ],
    );
  }
}
