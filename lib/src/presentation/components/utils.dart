import 'dart:math';

import 'package:flutter/material.dart';
import 'package:vpn_app/vpn_app.dart';

final dateLabels = ['Monday'];
List<T> uniqueBy<T, K>(List<T> list, K Function(T) keySelector) {
  final seenKeys = <K>{};
  final result = <T>[];

  for (final element in list) {
    final key = keySelector(element);
    if (seenKeys.add(key)) {
      result.add(element);
    }
  }

  return result;
}

class NavigationItem {
  final IconData icon;
  final String labelKey;
  final List<NavigationSubItem>? subItems;

  NavigationItem({required this.icon, required this.labelKey, this.subItems});
}

class NavigationSubItem {
  final IconData icon;
  final String label;
  final String name;
  final PageRouteInfo<void>? route;

  NavigationSubItem({
    required this.icon,
    required this.label,
    required this.name,
    this.route,
  });
}

final _random = Random();
Color getReadableRandomColor() {
  final int r = _random.nextInt(156);
  final int g = _random.nextInt(156);
  final int b = _random.nextInt(156);

  return Color.fromARGB(255, r, g, b);
}

// Version avec badges et couleurs (structure étendue si nécessaire)
class NavigationSubItemExtended {
  final IconData icon;
  final String label;
  final Color? color;
  final bool haveBadge;
  final String? screen;
  final PageRouteInfo<void>? route;

  NavigationSubItemExtended({
    required this.icon,
    required this.label,
    this.color,
    this.route,
    this.haveBadge = false,
    this.screen,
  });
}

final List<NavigationItem> navigationItems = [];
