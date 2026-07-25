import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/app_breakpoints.dart';
import '../../../core/app_theme.dart';

/// DEMO ONLY — the guide's padding experiment, live.
///
/// Everything below is inside `Padding(EdgeInsets.all(15))`:
///   * `MediaQuery.sizeOf(context).width` prints the untouched screen width —
///     it knows the device and nothing about this widget.
///   * `LayoutBuilder`'s `maxWidth` prints 30 less (15 left + 15 right) —
///     it measures the space actually left over.
///
/// It also shows the keyboard trap: `OrientationBuilder` reports the shape of
/// its own box, so a short, wide box reads "landscape" while the phone is
/// standing up. For the device, use `MediaQuery.orientationOf`.
class ResponsiveLabSheet extends StatelessWidget {
  const ResponsiveLabSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => const ResponsiveLabSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final deviceOrientation = MediaQuery.orientationOf(context);
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return SafeArea(
      child: SingleChildScrollView(
        // The 15pt of the experiment.
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Responsive Lab',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: AppTheme.ink,
              ),
            ),
            SizedBox(height: 12.h),
            _Row(
              label: 'MediaQuery.sizeOf',
              value: '${size.width.toStringAsFixed(1)}'
                  ' × ${size.height.toStringAsFixed(1)}',
              note: 'the whole screen — blind to any padding',
            ),
            _Row(
              label: 'Active breakpoint',
              value: AppBreakpoints.labelFor(size.width),
              note: 'drives the page shape (ResponsiveBuilder)',
            ),
            _Row(
              label: 'MediaQuery.orientationOf',
              value: deviceOrientation.name,
              note: 'the physical device',
            ),
            _Row(
              label: 'Keyboard inset',
              value: viewInsets.bottom.toStringAsFixed(1),
              note: 'why forms need SingleChildScrollView',
            ),
            SizedBox(height: 8.h),
            // A deliberately short, wide box: bounded height, so
            // OrientationBuilder has something real to measure.
            SizedBox(
              height: 132.h,
              child: OrientationBuilder(
                builder: (context, boxOrientation) => LayoutBuilder(
                  builder: (context, constraints) => Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceSoft,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Row(
                          label: 'LayoutBuilder.maxWidth',
                          value: constraints.maxWidth.toStringAsFixed(1),
                          note: '= screen − 30 (the 15pt padding), '
                              'minus this box\'s own 10',
                        ),
                        _Row(
                          label: 'OrientationBuilder (this box)',
                          value: boxOrientation.name,
                          note: boxOrientation == deviceOrientation
                              ? 'matches the device — by coincidence'
                              : '≠ device (${deviceOrientation.name}): it only '
                                  "compares this box's width vs height",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value, required this.note});

  final String label;
  final String value;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13.sp, color: AppTheme.inkSoft),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
          Text(
            note,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11.sp, color: AppTheme.inkSoft),
          ),
        ],
      ),
    );
  }
}
