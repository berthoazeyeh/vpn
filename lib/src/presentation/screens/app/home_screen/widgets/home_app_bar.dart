import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';
import 'package:vpn_app/src/router/app_router.dart';
import 'package:vpn_app/vpn_app.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        children: [
          InkWell(
            onTap: () {},
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: VpnColors.card,
                shape: BoxShape.circle,
                border: Border.all(color: VpnColors.cardBorder, width: 1),
              ),
              child: const Icon(
                Icons.menu_rounded,
                color: VpnColors.textSub,
                size: 20,
              ),
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: () => context.router.navigate(PremiumRoute()),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.amberAccent, Colors.amberAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: VpnColors.gold.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    MaterialCommunityIcons.crown,
                    color: Colors.black,
                    size: 16,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'Premium',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 20),
          InkWell(
            onTap: () => context.router.navigate(SpeedTestRoute()),

            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: VpnColors.card,
                shape: BoxShape.circle,
                border: Border.all(color: VpnColors.cardBorder, width: 1),
              ),
              child: const Icon(
                Icons.speed_outlined,
                color: VpnColors.textSub,
                size: 20,
              ),
            ),
          ),
          // NotificationButton(count: 2, onTap: () {}),
        ],
      ),
    );
  }
}
