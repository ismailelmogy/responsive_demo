import 'package:flutter/material.dart';

import '../../data/models.dart';
import 'widgets/book_grid.dart';
import 'widgets/category_nav.dart';
import 'widgets/category_tabs.dart';
import 'widgets/category_top_bar.dart';

/// Phone layout, exactly as drawn in Figma: top bar, scrolling tab strip,
/// 2-column grid, bottom nav.
///
/// Note what is NOT here: no fixed heights, and the grid is the only
/// scrollable — the bar and tabs stay put while content scrolls under them.
class MobileCategory extends StatelessWidget {
  const MobileCategory({
    super.key,
    required this.books,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.navIndex,
    required this.onNavSelected,
  });

  final List<Book> books;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;
  final int navIndex;
  final ValueChanged<int> onNavSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CategoryTopBar(),
        CategoryTabs(selected: selectedCategory, onSelected: onCategorySelected),
        // Expanded, not a fixed height: the grid takes whatever vertical space
        // is left after the bars — which is also what makes the keyboard and
        // rotation cases behave.
        Expanded(child: BookGrid(books: books)),
        CategoryBottomNav(index: navIndex, onSelected: onNavSelected),
      ],
    );
  }
}
