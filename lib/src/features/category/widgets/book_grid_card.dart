import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/app_theme.dart';
import '../../../data/models.dart';

/// Step 4 + step 5 in one widget.
///
/// * no fixed width — the card fills whatever grid cell it lands in
/// * [AspectRatio] keeps the cover square on every screen
/// * the title can be long ("The Subtle Art of…"), so it gets maxLines +
///   ellipsis, and it sits in a [Flexible] so a large system font size can
///   never produce a RenderFlex overflow
class BookGridCard extends StatelessWidget {
  const BookGridCard({super.key, required this.book});

  final Book book;

  /// Fixed line box, so the height the text needs is a calculation and not a
  /// guess — [textBlockHeight] uses the same number.
  static const double lineHeight = 1.3;

  static double get titleFontSize => 15.sp;
  static double get priceFontSize => 15.sp;
  static double get coverToTitleGap => 10.h;
  static double get titleToPriceGap => 4.h;

  /// Height of everything under the square cover.
  ///
  /// The grid delegate needs this to size a cell. It respects the user's font
  /// scale, so cranking text size up in the OS settings can't overflow the card
  /// — the cells just get taller.
  static double textBlockHeight(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    return coverToTitleGap +
        scaler.scale(titleFontSize) * lineHeight +
        titleToPriceGap +
        scaler.scale(priceFontSize) * lineHeight +
        1; // rounding slack
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AspectRatio(
          aspectRatio: 1, // the cover is square in the Category frame
          child: _Cover(book: book),
        ),
        SizedBox(height: coverToTitleGap),
        Flexible(
          child: Text(
            book.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: titleFontSize,
              height: lineHeight,
              fontWeight: FontWeight.w600,
              color: AppTheme.ink,
            ),
          ),
        ),
        SizedBox(height: titleToPriceGap),
        Text(
          '\$${book.price.toStringAsFixed(2)}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: priceFontSize,
            height: lineHeight,
            fontWeight: FontWeight.w700,
            color: AppTheme.primary,
          ),
        ),
      ],
    );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: Image.network(
        book.coverUrl,
        fit: BoxFit.cover,
        // Offline, or before the bytes land: the box keeps its size either way,
        // because the size comes from AspectRatio, not from the image.
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : _CoverFallback(book: book),
        errorBuilder: (context, error, stackTrace) => _CoverFallback(book: book),
      ),
    );
  }
}

class _CoverFallback extends StatelessWidget {
  const _CoverFallback({required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    // Stable per-title tint so the placeholder doesn't flicker between builds.
    final hue = (book.title.hashCode % 360).abs().toDouble();
    final color = HSLColor.fromAHSL(1, hue, 0.32, 0.72).toColor();

    return Container(
      color: color,
      alignment: Alignment.center,
      padding: EdgeInsets.all(8.r),
      child: Text(
        book.title,
        textAlign: TextAlign.center,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}
