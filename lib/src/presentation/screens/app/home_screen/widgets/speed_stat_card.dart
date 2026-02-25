import 'package:flutter/material.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';
import 'package:vpn_app/vpn_app.dart';

class SpeedStatCard extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final IconData arrowIcon;
  final Color accentColor;
  final double barValue;

  const SpeedStatCard({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.arrowIcon,
    required this.accentColor,
    required this.barValue,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: VpnColors.card.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: VpnColors.cardBorder, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  label,
                  style: GoogleFonts.libreBaskerville(
                    color: VpnColors.textSub,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
                const Spacer(),
                Icon(arrowIcon, size: 20, color: VpnColors.textSub),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    color: VpnColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    unit,
                    style: const TextStyle(
                      color: VpnColors.textSub,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SpeedBar(value: barValue, color: accentColor),
          ],
        ),
      ),
    );
  }
}

class SpeedBar extends StatelessWidget {
  final double value;
  final Color color;
  final int dotCount;
  final double spacing;
  final double height;
  final Duration baseDuration;

  const SpeedBar({
    super.key,
    required this.value,
    required this.color,
    this.dotCount = 40,
    this.spacing = 1.0,
    this.height = 10.0,
    this.baseDuration = const Duration(milliseconds: 200),
  });

  @override
  Widget build(BuildContext context) {
    const borderWidth = 1.0;
    const horizontalPadding = 4.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth =
            constraints.maxWidth - horizontalPadding - (borderWidth * 2);
        final totalSpacing = (dotCount - 1) * spacing;
        final dotWidth = (availableWidth - totalSpacing) / dotCount;

        return Container(
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 1),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: VpnColors.textSub, width: borderWidth),
          ),
          child: Row(
            children: List.generate(dotCount, (i) {
              final filled = (i + 1) / dotCount <= value;

              return Padding(
                padding: EdgeInsets.only(
                  right: i == dotCount - 1 ? 0 : spacing,
                ),
                child: AnimatedContainer(
                  duration: baseDuration + Duration(milliseconds: i * 15),
                  curve: Curves.easeIn,
                  width: dotWidth,
                  height: height,
                  decoration: BoxDecoration(
                    color: filled ? color : VpnColors.textPrimary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
