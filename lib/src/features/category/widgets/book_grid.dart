import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/app_spacing.dart';
import '../../../core/app_theme.dart';
import '../../../data/models.dart';
import 'book_grid_card.dart';

/// Step 6 — the small decision: how many columns?
///
/// Taken from the parent's [BoxConstraints], never from `MediaQuery`, because
/// only the constraints know the space left *after* the rail, the gutters and
/// the max-width cap. Same code gives 2 columns on a 375pt phone, 3–4 on a
/// tablet, and it reacts to rotation for free.
///
/// The cell height is computed from the measured tile width instead of a
/// guessed `childAspectRatio`, so the square cover + title + price always fit.
class BookGrid extends StatelessWidget {
  const BookGrid({super.key, required this.books});

  final List<Book> books;

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) return const _EmptyState();

    final gutter = AppSpacing.gutter;
    final gap = AppSpacing.gridGap;

    return LayoutBuilder(
      builder: (context, constraints) {
        final contentWidth = constraints.maxWidth - gutter * 2;

        // One column per ~168pt of real space, never fewer than 2 (the design)
        // and never more than 6 (past that, cards get silly on a big monitor).
        final columns = (contentWidth / AppSpacing.bookColumnTarget)
            .floor()
            .clamp(2, 6);

        final tileWidth = (contentWidth - gap * (columns - 1)) / columns;

        return GridView.builder(
          padding: EdgeInsets.fromLTRB(gutter, 8.h, gutter, 24.h),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: gap,
            mainAxisSpacing: 20.h,
            // square cover (= tileWidth, because aspectRatio is 1) plus the
            // measured text block. Never a hardcoded childAspectRatio: in
            // landscape the vertical scale shrinks while text does not, and a
            // guessed ratio overflows.
            mainAxisExtent: tileWidth + BookGridCard.textBlockHeight(context),
          ),
          itemCount: books.length,
          itemBuilder: (context, index) => BookGridCard(book: books[index]),
        );
      },
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.gutter),
        child: Text(
          'No books in this category yet.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15.sp, color: AppTheme.inkSoft),
        ),
      ),
    );
  }
}
