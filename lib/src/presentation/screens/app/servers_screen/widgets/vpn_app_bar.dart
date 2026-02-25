import 'package:flutter/material.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';
import 'package:vpn_app/vpn_app.dart';

class VpnAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final VoidCallback? onBack;

  const VpnAppBar({super.key, required this.title, this.actions, this.onBack});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      leading: GestureDetector(
        onTap: onBack ?? () => Navigator.maybePop(context),
        child: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: VpnColors.card,
            shape: BoxShape.circle,
            border: Border.all(color: VpnColors.cardBorder, width: 1),
          ),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: VpnColors.textSub,
            size: 16,
          ),
        ),
      ),
      title: Text(
        title,
        style: GoogleFonts.montserrat(
          color: VpnColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: actions,
    );
  }
}

class InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? iconColor;
  final Widget? customLeading;

  const InfoChip({
    super.key,
    required this.icon,
    required this.label,
    this.iconColor,
    this.customLeading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2744),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFF2A3A60), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          customLeading ??
              Icon(icon, color: iconColor ?? VpnColors.textSub, size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFB0BDD8),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
