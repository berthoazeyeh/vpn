import 'package:flutter/material.dart';
import 'package:vpn_app/src/router/app_router.dart';
import 'package:vpn_app/vpn_app.dart';

import 'utils.dart';

class NavigationConfig {
  final PageRouteInfo<void> route;
  final String moduleCode;
  final NavigationItem navigationItem;

  const NavigationConfig({
    required this.route,
    required this.moduleCode,
    required this.navigationItem,
  });
}

final List<NavigationConfig> navigationConfigs = [
  NavigationConfig(
    moduleCode: "",
    route: HomeRoute(),
    navigationItem: NavigationItem(
      icon: Icons.add_ic_call_outlined,
      labelKey: '',
    ),
  ),
  NavigationConfig(
    moduleCode: "",
    route: SelectServerRoute(),
    navigationItem: NavigationItem(
      icon: Icons.add_ic_call_outlined,
      labelKey: '',
    ),
  ),
  NavigationConfig(
    moduleCode: "",
    route: SpeedTestRoute(),
    navigationItem: NavigationItem(
      icon: Icons.add_ic_call_outlined,
      labelKey: '',
    ),
  ),
  NavigationConfig(
    moduleCode: "",
    route: PremiumRoute(),
    navigationItem: NavigationItem(
      icon: Icons.add_ic_call_outlined,
      labelKey: '',
    ),
  ),
  NavigationConfig(
    moduleCode: "",
    route: ProfilRoute(),
    navigationItem: NavigationItem(
      icon: Icons.add_ic_call_outlined,
      labelKey: '',
    ),
  ),
];

List<NavigationConfig> getAccessibleNavigationConfigs() {
  return navigationConfigs;
}

List<PageRouteInfo<void>> getAccessibleRoutes() {
  return getAccessibleNavigationConfigs()
      .map((config) => config.route)
      .toList();
}

List<NavigationItem> getAccessibleNavigationItems() {
  return getAccessibleNavigationConfigs()
      .map((config) => config.navigationItem)
      .toList();
}

int? findRouteIndexInConfigs(PageRouteInfo<void> route) {
  return navigationConfigs.indexWhere(
    (config) => config.route.runtimeType == route.runtimeType,
  );
}

int? findRouteIndexInAccessibleConfigs(
  PageRouteInfo<void> route,
  List<NavigationConfig> accessibleConfigs,
) {
  return accessibleConfigs.indexWhere(
    (config) => config.route.runtimeType == route.runtimeType,
  );
}

class ModuleCodes {
  static const String all = 'all';
}
