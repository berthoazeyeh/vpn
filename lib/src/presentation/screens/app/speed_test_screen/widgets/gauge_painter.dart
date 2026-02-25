import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';

class SpeedGauge extends StatelessWidget {
  final double value;
  final double maxValue;
  final double progress;
  final String statusLabel;

  const SpeedGauge({
    super.key,
    required this.value,
    required this.maxValue,
    required this.progress,
    required this.statusLabel,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 330,
      height: 330,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(330, 330),
            painter: _GaugePainter(
              value: value,
              maxValue: maxValue,
              progress: progress,
              activeColor: const Color(0xFF4A6CF7),
            ),
          ),

          Container(
            width: 145,
            height: 145,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [
                  Color(0xFF081436),
                  Color(0xFF0D1E50),
                  Color(0xFF081436),
                ],
                stops: [0.0, 0.6, 1.0],
              ),
            ),
          ),

          // Textes au centre
          Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 5,
            children: [
              Text(
                statusLabel,
                style: const TextStyle(
                  color: Color(0xFF8899BB),
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                (progress * 200).toStringAsFixed(1),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                  height: 1.0,
                ),
              ),
              const Text(
                'Mbps',
                style: TextStyle(
                  color: Color(0xFF8899BB),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double value;
  final double maxValue;
  final double progress;
  final Color activeColor;

  _GaugePainter({
    required this.value,
    required this.maxValue,
    required this.progress,
    required this.activeColor,
  });

  static const double _startAngle = 90 * math.pi / 180;
  static const double _sweepAngle = 360 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2 - 30;
    final tickRadius = outerRadius;

    const double arcStart = math.pi;
    const double arcSweep = -math.pi;
    const double baseWidth = 60.0;

    const double fadeRatio = 0.15;

    final sweepGradient = SweepGradient(
      startAngle: arcStart + arcSweep,
      endAngle: arcStart,
      colors: const [
        VpnColors.bg,
        VpnColors.bg,
        Color(0xFF1A2744),
        Color(0xFF1A2744),
        VpnColors.bg,
        VpnColors.bg,
      ],
      stops: const [0.0, 0.02, fadeRatio, 1.0 - fadeRatio, 0.99, 1.0],
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      arcStart,
      arcSweep,
      false,
      Paint()
        ..shader = sweepGradient.createShader(
          Rect.fromCircle(center: center, radius: outerRadius),
        )
        ..style = PaintingStyle.stroke
        ..strokeWidth = baseWidth
        ..strokeCap = StrokeCap.butt,
    );

    final sweepGradient1 = SweepGradient(
      startAngle: math.pi,
      endAngle: 2 * math.pi,
      colors: const [
        VpnColors.bg,
        VpnColors.bg,
        VpnColors.card,
        VpnColors.card,
        VpnColors.bg,
        VpnColors.bg,
      ],
      stops: const [0.0, 0.02, fadeRatio, 1.0 - fadeRatio, 0.98, 1.0],
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius - 53),
      math.pi,
      math.pi,
      false,
      Paint()
        ..shader = sweepGradient1.createShader(
          Rect.fromCircle(center: center, radius: outerRadius),
        )
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.butt,
    );
    _drawTickLabels(canvas, center, outerRadius + 20);

    if (progress > 0) {
      final sweepProgress = _sweepAngle * progress;

      final gradientPaint = Paint()
        ..shader = SweepGradient(
          startAngle: _startAngle,
          endAngle: _startAngle + sweepProgress,
          colors: const [
            Color(0xFF2A5BCC),
            Color(0xFF4A7FFF),
            Color(0xFF6A9FFF),
          ],

          stops: const [0.0, 0.6, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: outerRadius))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: outerRadius - 40),
        _startAngle,
        sweepProgress,
        false,
        gradientPaint,
      );

      final endAngle = _startAngle + sweepProgress;
      final tipX = center.dx + (outerRadius - 40) * math.cos(endAngle);
      final tipY = center.dy + (outerRadius - 40) * math.sin(endAngle);

      canvas.drawCircle(
        Offset(tipX, tipY),
        12,
        Paint()
          ..color = const Color(0xFF4A7FFF).withValues(alpha: 0.55)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
      );
      canvas.drawCircle(Offset(tipX, tipY), 5, Paint()..color = Colors.white);
    }

    _drawTicks(canvas, center, tickRadius);
  }

  void _drawTicks(Canvas canvas, Offset center, double tickRadius) {
    const int totalTicks = 60;
    for (int i = 0; i <= totalTicks; i++) {
      final angle = _startAngle + (_sweepAngle / totalTicks) * i;
      final tickLength = 9.0;

      final outerX = center.dx + tickRadius * math.cos(angle);
      final outerY = center.dy + tickRadius * math.sin(angle);
      final innerX = center.dx + (tickRadius - tickLength) * math.cos(angle);
      final innerY = center.dy + (tickRadius - tickLength) * math.sin(angle);

      canvas.drawLine(
        Offset(outerX, outerY),
        Offset(innerX, innerY),
        Paint()
          ..color = const Color(0xFF3A5080)
          ..strokeWidth = 2.9
          ..strokeCap = StrokeCap.square,
      );
    }
  }

  void _drawTickLabels(Canvas canvas, Offset center, double labelRadius) {
    final labels = ['1g', '20', '50', '100', '200', '300', '500', '750'];
    const int count = 8;

    // 6h = 90° = math.pi / 2
    const double startAngle = math.pi / 2;
    const double sweepAngle = 2 * math.pi; // 360° complet

    final textPainter = TextPainter(textDirection: ui.TextDirection.ltr);

    for (int i = 0; i < count; i++) {
      final angle = startAngle + (sweepAngle / (count)) * i;
      final lx = center.dx + labelRadius * math.cos(angle);
      final ly = center.dy + labelRadius * math.sin(angle);
      bool isEven = i % 2 == 0;

      textPainter.text = TextSpan(
        text: labels[i],
        style: const TextStyle(
          color: ui.Color.fromARGB(255, 127, 136, 156),
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      );
      textPainter.layout();
      canvas.save();
      canvas.translate(lx, ly);
      canvas.rotate(
        isEven
            ? 0
            : i <= 4
            ? -(angle + math.pi)
            : angle + math.pi / 2,
      );

      textPainter.paint(
        canvas,
        Offset(-textPainter.width / 2, -textPainter.height / 2),
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_GaugePainter old) =>
      old.progress != progress || old.value != value;
}
