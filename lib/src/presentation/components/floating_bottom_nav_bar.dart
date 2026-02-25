import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class InterestsBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int notificationCount;

  const InterestsBottomNavBar({
    required this.currentIndex,
    required this.onTap,
    this.notificationCount = 0,
    super.key,
  });

  // Couleurs reprises du thème VPN
  static const Color _activePrimary = Color(0xFF4361EE);
  static const Color _navBg = Color(0xFF111827);
  static const Color _inactiveColor = Color(0xFF64748B);
  static const Color _activeTextColor = Color(0xFFF1F5F9);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(color: _navBg),
      child: Row(
        children: [
          // Home
          _buildNavItem(
            context: context,
            icon: EvilIcons.chart,
            activeIcon: AntDesign.home,
            label: 'Home',
            index: 0,
          ),
          // Server
          _buildNavItem(
            context: context,
            icon: Icons.language_outlined,
            activeIcon: Icons.language_rounded,
            label: 'Server',
            index: 1,
          ),
          _buildCentralButton(context),
          _buildNavItem(
            context: context,
            icon: MaterialCommunityIcons.crown,
            activeIcon: Icons.workspace_premium_rounded,
            label: 'Premium',
            index: 3,
          ),
          _buildNavItem(
            context: context,
            icon: Icons.person_outline_rounded,
            activeIcon: Icons.person_rounded,
            label: 'Profile',
            index: 4,
            hasBadge: notificationCount > 0,
            badgeCount: notificationCount,
          ),
        ],
      ),
    );
  }

  Widget _buildCentralButton(BuildContext context) {
    final isActive = currentIndex == 2;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(2),
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: Transform.translate(
            offset: const Offset(0, -18),
            child: Container(
              padding: EdgeInsets.all(9),
              decoration: BoxDecoration(shape: BoxShape.circle, color: _navBg),
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      Color.fromARGB(255, 14, 54, 232),
                      Color.fromARGB(255, 21, 93, 236),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(
                        255,
                        18,
                        58,
                        239,
                      ).withValues(alpha: 0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.35),
                    width: 2,
                  ),
                ),
                child: Icon(
                  isActive
                      ? Icons.speed_rounded
                      : MaterialCommunityIcons.speedometer_medium,
                  color: Colors.white,
                  size: 26,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    bool hasBadge = false,
    int badgeCount = 0,
  }) {
    final isActive = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Icon(
                      isActive ? activeIcon : icon,
                      key: ValueKey(isActive),
                      size: 22,
                      color: isActive ? _activePrimary : _inactiveColor,
                    ),
                  ),
                  if (hasBadge && badgeCount > 0)
                    Positioned(
                      right: -7,
                      top: -5,
                      child: Container(
                        padding: badgeCount > 9
                            ? const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 2,
                              )
                            : null,
                        constraints: const BoxConstraints(
                          minWidth: 17,
                          minHeight: 17,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444),
                          shape: badgeCount > 9
                              ? BoxShape.rectangle
                              : BoxShape.circle,
                          borderRadius: badgeCount > 9
                              ? BorderRadius.circular(9)
                              : null,
                          border: Border.all(color: _navBg, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            badgeCount > 99 ? '99+' : '$badgeCount',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: badgeCount > 9 ? 8 : 9,
                              fontWeight: FontWeight.bold,
                              height: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: isActive ? _activeTextColor : _inactiveColor,
                  height: 1.2,
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
