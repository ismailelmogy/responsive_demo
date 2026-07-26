import 'package:flutter/material.dart';

import '../../data/models.dart';
import 'widgets/book_grid.dart';
import 'widgets/category_nav.dart';
import 'widgets/category_tabs.dart';
import 'widgets/category_top_bar.dart';

/// Tablet / desktop layout — the SAME widgets, rearranged.
///
/// Bottom nav becomes a side [NavigationRail], and the content column is
/// capped so a 1600pt window doesn't stretch a phone design across the room.
/// Nothing inside [BookGrid] or [CategoryTabs] changed: they read their own
/// constraints and adapt on their own.
class TabletCategory extends StatelessWidget {
  const TabletCategory({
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
    return Row(
      children: [
        CategoryNavRail(index: navIndex, onSelected: onNavSelected),
        const VerticalDivider(width: 1),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Column(
                children: [
                  const CategoryTopBar(),
                  CategoryTabs(
                    selected: selectedCategory,
                    onSelected: onCategorySelected,
                  ),
                  Expanded(child: BookGrid(books: books)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
