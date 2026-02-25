import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vpn_app/src/presentation/components/floating_bottom_nav_bar.dart';
import 'package:vpn_app/vpn_app.dart';

import 'navigation_config.dart';

@RoutePage()
class MainShellPage extends StatelessWidget {
  const MainShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final accessibleRoutes = getAccessibleRoutes();

    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return AutoTabsRouter(
      routes: [...accessibleRoutes],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return Scaffold(
          key: scaffoldKey,
          body: child,
          resizeToAvoidBottomInset: false,
          bottomNavigationBar: Builder(
            builder: (context) {
              return InterestsBottomNavBar(
                key: ValueKey(context.locale.languageCode),
                currentIndex: tabsRouter.activeIndex,
                onTap: (index) {
                  HapticFeedback.lightImpact();

                  if (tabsRouter.activeIndex == index) {
                    return;
                  } else {
                    tabsRouter.setActiveIndex(index);
                  }
                },
                notificationCount: 0,
              );
            },
          ),
        );
      },
    );
  }
}
