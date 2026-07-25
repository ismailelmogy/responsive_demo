import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/app_spacing.dart';
import '../../../core/app_theme.dart';
import '../../../data/demo_data.dart';

/// Step 5 + step 6 — a row whose item count is variable.
///
/// The decision is taken from [LayoutBuilder] constraints (the space this strip
/// actually got, after the page gutter) and NOT from the screen size:
///   * not enough room  -> the designed horizontally-scrolling strip
///   * enough room      -> [Wrap], so nothing is hidden behind a scroll
class CategoryTabs extends StatelessWidget {
  const CategoryTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final gutter = AppSpacing.gutter;

    return LayoutBuilder(
      builder: (context, constraints) {
        final tabs = [
          for (final name in bookCategories)
            _CategoryTab(
              label: name,
              selected: name == selected,
              onTap: () => onSelected(name),
            ),
        ];

        // Rough width the strip needs; if it fits, wrapping reads better.
        final fitsWithoutScrolling =
            constraints.maxWidth - gutter * 2 >= bookCategories.length * 92;

        if (fitsWithoutScrolling) {
          return Padding(
            padding: EdgeInsets.fromLTRB(gutter, 8.h, gutter, 12.h),
            child: Wrap(
              spacing: 24.w,
              runSpacing: 12.h,
              children: tabs,
            ),
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.fromLTRB(gutter, 8.h, gutter, 12.h),
          child: Row(
            spacing: 24.w,
            children: tabs,
          ),
        );
      },
    );
  }
}

class _CategoryTab extends StatelessWidget {
  const _CategoryTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppTheme.ink : AppTheme.inkSoft,
            ),
          ),
          SizedBox(height: 6.h),
          // The purple underline under the active tab.
          Container(
            height: 2.h,
            width: selected ? 18.w : 0,
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
        ],
      ),
    );
  }
}
