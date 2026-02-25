import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';
import 'package:vpn_app/src/presentation/screens/app/home_screen/widgets/home_app_bar.dart';
import 'package:vpn_app/vpn_app.dart';

import 'widgets/speed_stat_card.dart';

class _RotatingRingPainter extends CustomPainter {
  final double angle;
  final Color color;

  _RotatingRingPainter({required this.angle, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Anneau extérieur en tirets
    final dashPaint = Paint()
      ..color = color.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9.5;

    const dashCount = 80;
    const dashLength = 0.06;
    const gapLength = 0.05;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = angle + (i * (dashLength + gapLength));
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - 4),
        startAngle,
        dashLength,
        false,
        dashPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_RotatingRingPainter old) => old.angle != angle;
}

class AnimatedPowerRing extends StatelessWidget {
  final double size;
  final bool isConnected;

  const AnimatedPowerRing({
    super.key,
    required this.size,
    required this.isConnected,
  });

  @override
  Widget build(BuildContext context) {
    final color = isConnected ? VpnColors.green : Colors.grey;
    return CustomPaint(
      size: Size(size, size),
      painter: _RotatingRingPainter(angle: 2 * math.pi, color: color),
    );
  }
}

// ============================================================
//  5. COMPOSANT — Bouton Power central
// ============================================================
class PowerButton extends StatelessWidget {
  final bool isConnected;
  final VoidCallback onTap;

  const PowerButton({
    super.key,
    required this.isConnected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ringSize = 220.0;
    final btnSize = 160.0;

    return SizedBox(
      width: ringSize,
      height: ringSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Anneau animé
          AnimatedPowerRing(size: ringSize, isConnected: isConnected),

          // Halo glow derrière le bouton
          // AnimatedContainer(
          //   duration: const Duration(milliseconds: 600),
          //   width: btnSize + 20,
          //   height: btnSize + 20,
          //   decoration: BoxDecoration(
          //     shape: BoxShape.circle,
          //     boxShadow: [
          //       BoxShadow(
          //         color: (isConnected ? VpnColors.green : VpnColors.accent)
          //             .withValues(alpha: 0.35),
          //         blurRadius: 40,
          //         spreadRadius: 8,
          //       ),
          //     ],
          //   ),
          // ),

          // Bouton principal
          GestureDetector(
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: btnSize,
              height: btnSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isConnected
                    ? const LinearGradient(
                        colors: [Color(0xFF16A34A), Color(0xFF22C55E)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : const LinearGradient(
                        colors: [Color(0xFF1E2D45), Color(0xFF2A3F5F)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                border: Border.all(
                  color: (isConnected ? VpnColors.green : VpnColors.accent)
                      .withValues(alpha: 0.5),
                  width: 20,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                Icons.power_settings_new_rounded,
                color: isConnected ? Colors.white : VpnColors.accent,
                size: 44,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isConnected = false;

  void _toggleConnection() {
    setState(() => _isConnected = !_isConnected);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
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
                borderRadius: BorderRadius.circular(14),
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
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF0A1020).withValues(alpha: 0.7),
                      blurRadius: 1,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Image.asset(Assets.images.bg.path)],
              ),
            ),
          ),

          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.8,
                  colors: [
                    VpnColors.bg.withValues(alpha: 0.0),
                    VpnColors.bg.withValues(alpha: 0.6),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  HomeAppBar(),
                  Expanded(
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          'Secure connection',
                          style: GoogleFonts.libreBaskerville(
                            color: VpnColors.textSub,
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _isConnected ? '00.34.37' : '00.00.00',
                          style: GoogleFonts.libreBaskerville(
                            color: VpnColors.textPrimary,
                            fontSize: 42,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),

                        const SizedBox(height: 12),

                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: VpnColors.card.withValues(alpha: 0.8),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: VpnColors.cardBorder,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircleAvatar(
                                  radius: 10,
                                  backgroundImage: NetworkImage(
                                    "https://flagcdn.com/w40/${"us"}.png",
                                  ),
                                ),

                                const SizedBox(width: 8),
                                Text(
                                  "United States",
                                  style: const TextStyle(
                                    color: VpnColors.textPrimary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: VpnColors.textSub,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Bouton Power
                        PowerButton(
                          isConnected: _isConnected,
                          onTap: _toggleConnection,
                        ),

                        const SizedBox(height: 20),

                        // Label tap to connect
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 400),
                          opacity: 1.0,
                          child: Text(
                            _isConnected
                                ? 'Tap to Disconnect'
                                : 'Tap to Connect',
                            style: GoogleFonts.montserrat(
                              color: VpnColors.textPrimary,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.9,
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),
                        Spacer(),
                        // Stats Download / Upload
                        Row(
                          children: [
                            SpeedStatCard(
                              label: 'DOWNLOAD',
                              value: '36.5',
                              unit: 'MB/S',
                              arrowIcon: FontAwesome.angle_double_down,
                              accentColor: VpnColors.green,
                              barValue: _isConnected ? 0.72 : 0.0,
                            ),
                            const SizedBox(width: 8),
                            SpeedStatCard(
                              label: 'UPLOAD',
                              value: '36.5',
                              unit: 'MB/S',
                              arrowIcon: FontAwesome.angle_double_up,

                              accentColor: VpnColors.gold,
                              barValue: _isConnected ? 0.55 : 0.0,
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
