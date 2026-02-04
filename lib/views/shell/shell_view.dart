import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../services/router_service.dart';

class ShellView extends StatefulWidget {
  const ShellView({super.key, required this.child});

  final Widget child;

  @override
  State<ShellView> createState() => _ShellViewState();
}

class _ShellViewState extends State<ShellView> {
  static const _tabs = [
    (label: 'Profile', route: AppRoutes.profile, icon: Icons.person),
    (label: 'Home', route: AppRoutes.home, icon: Icons.home),
    (label: 'Ranking', route: AppRoutes.ranking, icon: Icons.emoji_events),
  ];

  int _locationToIndex(String location) {
    final index = _tabs.indexWhere((t) => t.route == location);
    return index == -1 ? 1 : index;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final currentIndex = _locationToIndex(location);

    final isWide = MediaQuery.of(context).size.width >= 900;

    void onTap(int index) {
      context.go(_tabs[index].route);
    }

    if (!isWide) {
      return Scaffold(
        body: widget.child,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          items: [
            for (final t in _tabs)
              BottomNavigationBarItem(
                icon: Icon(t.icon),
                label: t.label,
              ),
          ],
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: currentIndex,
            onDestinationSelected: onTap,
            labelType: NavigationRailLabelType.all,
            destinations: [
              for (final t in _tabs)
                NavigationRailDestination(
                  icon: Icon(t.icon),
                  label: Text(t.label),
                ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: widget.child),
        ],
      ),
    );
  }
}
