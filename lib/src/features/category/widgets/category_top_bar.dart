import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/app_spacing.dart';
import '../../../core/app_theme.dart';
import 'responsive_lab_sheet.dart';

/// Search · title · bell, as in the frame.
///
/// The title sits in an [Expanded] so it stays centred at any width and
/// ellipsises instead of pushing the icons off screen.
class CategoryTopBar extends StatelessWidget {
  const CategoryTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.gutter - 8, // icon buttons bring their own inset
        vertical: 4.h,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            tooltip: 'Search',
            icon: Icon(Icons.search, size: 26.r, color: AppTheme.ink),
          ),
          Expanded(
            child: Text(
              'Category',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: AppTheme.ink,
              ),
            ),
          ),
          // Demo-only affordance: the live MediaQuery / LayoutBuilder readout.
          // Delete this button and responsive_lab_sheet.dart for production.
          IconButton(
            onPressed: () => ResponsiveLabSheet.show(context),
            tooltip: 'Responsive Lab',
            icon: Icon(Icons.straighten, size: 22.r, color: AppTheme.inkSoft),
          ),
          _NotificationButton(),
        ],
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {},
      tooltip: 'Notifications',
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(Icons.notifications_none, size: 26.r, color: AppTheme.ink),
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 7.r,
              height: 7.r,
              decoration: const BoxDecoration(
                color: AppTheme.badge,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
