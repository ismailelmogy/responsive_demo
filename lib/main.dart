import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'src/core/app_design.dart';
import 'src/core/app_theme.dart';
import 'src/features/category/category_view.dart';

void main() => runApp(const BazarApp());

class BazarApp extends StatelessWidget {
  const BazarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery.fromView(
      view: View.of(context),
      child: Builder(
        builder: (context) => ScreenUtilInit(
          designSize: AppDesign.frameFor(MediaQuery.sizeOf(context)),
          builder: (context, child) => MaterialApp(
            title: 'Bazar — Responsive Category',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            home: const CategoryView(),
          ),
        ),
      ),
    );
  }
}
