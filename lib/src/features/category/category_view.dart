import 'package:flutter/material.dart';

import '../../core/responsive_builder.dart';
import '../../data/demo_data.dart';
import 'mobile_category.dart';
import 'tablet_category.dart';

/// Step 1 — the BIG decision.
///
/// The page shape changes on a wider screen (bottom nav becomes a side rail,
/// the tab strip stops scrolling, the grid gains columns), so this is a
/// MediaQuery-level decision taken once, at the top, via [ResponsiveBuilder].
///
/// Step 3 — every page starts with Scaffold + SafeArea, no exceptions.
class CategoryView extends StatefulWidget {
  const CategoryView({super.key});

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
  String _category = bookCategories.first;
  int _navIndex = 1; // "Category" tab, as in the design.

  @override
  Widget build(BuildContext context) {
    final books = booksIn(_category);

    return Scaffold(
      body: SafeArea(
        child: ResponsiveBuilder(
          mobile: MobileCategory(
            books: books,
            selectedCategory: _category,
            onCategorySelected: _selectCategory,
            navIndex: _navIndex,
            onNavSelected: _selectNav,
          ),
          tablet: TabletCategory(
            books: books,
            selectedCategory: _category,
            onCategorySelected: _selectCategory,
            navIndex: _navIndex,
            onNavSelected: _selectNav,
          ),
        ),
      ),
    );
  }

  void _selectCategory(String category) =>
      setState(() => _category = category);

  void _selectNav(int index) => setState(() => _navIndex = index);
}
