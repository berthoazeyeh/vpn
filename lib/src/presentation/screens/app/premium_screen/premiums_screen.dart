import 'package:flutter/material.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';
import 'package:vpn_app/src/presentation/screens/app/servers_screen/widgets/vpn_app_bar.dart';
import 'package:vpn_app/src/router/app_router.dart';
import 'package:vpn_app/vpn_app.dart';

@RoutePage()
class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VpnColors.bg,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AnimatedContainer(
              height: 300,
              width: double.infinity,
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                // borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomCenter,
                  colors: [
                    VpnColors.accent,
                    VpnColors.accent,
                    Color.fromARGB(255, 89, 107, 189),
                    Colors.transparent,
                    Colors.transparent,
                  ],
                ),
              ),

              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0A1020).withValues(alpha: 0.9),
                      blurRadius: 2,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Column(
            children: [
              VpnAppBar(
                title: 'Premium',
                onBack: () => context.router.navigate(HomeRoute()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
