import 'package:auto_route/auto_route.dart';
import 'package:vpn_app/src/presentation/components/main_shell_page.dart';
import 'package:vpn_app/src/presentation/screens/app/home_screen/home_screen.dart';
import 'package:vpn_app/src/presentation/screens/app/premium_screen/premiums_screen.dart';
import 'package:vpn_app/src/presentation/screens/app/profil_screen/profil_screen.dart';
import 'package:vpn_app/src/presentation/screens/app/servers_screen/servers_screen.dart';
import 'package:vpn_app/src/presentation/screens/app/speed_test_screen/speed_test_screen.dart';
import 'package:vpn_app/src/presentation/screens/auth/entry_screen/entry_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: EntryRoute.page, initial: true),

    AutoRoute(
      path: '/home',
      page: MainShellRoute.page,
      children: [
        AutoRoute(path: 'wel', initial: true, page: HomeRoute.page),
        AutoRoute(path: 'speed', page: SpeedTestRoute.page),
        AutoRoute(path: 'select', page: SelectServerRoute.page),
        AutoRoute(path: 'premium', page: PremiumRoute.page),
        AutoRoute(path: 'profil', page: ProfilRoute.page),
      ],
    ),
  ];
}

extension StringInitial on String {
  String get initials {
    final cleanName = trim();
    if (cleanName.isEmpty) {
      return "";
    }

    final parts = cleanName
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .toList();

    if (parts.isEmpty) {
      return "";
    }

    if (parts.length == 1) {
      final first = parts.first;
      return first.isNotEmpty ? first[0].toUpperCase() : "";
    }

    final firstInitial = parts[0].isNotEmpty ? parts[0][0] : "";
    final secondInitial = parts[1].isNotEmpty ? parts[1][0] : "";

    return (firstInitial + secondInitial).toUpperCase();
  }
}
