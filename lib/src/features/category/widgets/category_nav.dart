import 'package:flutter/material.dart';

import '../../../core/app_breakpoints.dart';

/// One source of truth for the four destinations, so the phone's bottom bar and
/// the tablet's side rail can never drift apart.
class _Destination {
  const _Destination(this.label, this.icon, this.selectedIcon);

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const List<_Destination> _destinations = [
  _Destination('Home', Icons.home_outlined, Icons.home_rounded),
  _Destination('Category', Icons.list_alt_outlined, Icons.list_alt_rounded),
  _Destination('Cart', Icons.shopping_cart_outlined, Icons.shopping_cart),
  _Destination('Profile', Icons.person_outline, Icons.person_rounded),
];

/// Phone: the bottom bar from the design.
class CategoryBottomNav extends StatelessWidget {
  const CategoryBottomNav({
    super.key,
    required this.index,
    required this.onSelected,
  });

  final int index;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: onSelected,
      // Raw, not 64.h: on a 568pt-tall phone the height factor is 0.70, which
      // squeezed the bar to 45pt and clipped the labels. Nav chrome is
      // structural — it doesn't scale with the design frame.
      height: 64,
      destinations: [
        for (final d in _destinations)
          NavigationDestination(
            icon: Icon(d.icon),
            selectedIcon: Icon(d.selectedIcon),
            label: d.label,
          ),
      ],
    );
  }
}

/// Tablet / desktop: the same destinations as a side rail — this is the page
/// shape change that justified the MediaQuery-level decision in CategoryView.
class CategoryNavRail extends StatelessWidget {
  const CategoryNavRail({
    super.key,
    required this.index,
    required this.onSelected,
  });

  final int index;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    // Wide desktop windows have room for labels beside the icons.
    final extended =
        MediaQuery.sizeOf(context).width >= AppBreakpoints.tablet + 200;

    return NavigationRail(
      selectedIndex: index,
      onDestinationSelected: onSelected,
      extended: extended,
      labelType: extended ? null : NavigationRailLabelType.all,
      destinations: [
        for (final d in _destinations)
          NavigationRailDestination(
            icon: Icon(d.icon),
            selectedIcon: Icon(d.selectedIcon),
            label: Text(d.label),
          ),
      ],
    );
  }
}
