import 'package:flutter/material.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';
import 'package:vpn_app/src/presentation/screens/app/servers_screen/widgets/vpn_app_bar.dart';
import 'package:vpn_app/src/router/app_router.dart';
import 'package:vpn_app/vpn_app.dart';

import 'widgets/gauge_painter.dart';
import 'widgets/speed_result_item.dart';

@RoutePage()
class SpeedTestScreen extends StatefulWidget {
  const SpeedTestScreen({super.key});

  @override
  State<SpeedTestScreen> createState() => _SpeedTestScreenState();
}

class _SpeedTestScreenState extends State<SpeedTestScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animCtrl;
  late Animation<double> _progressAnim;

  double _currentSpeed = 20.5;
  bool _isTesting = false;
  String _status = 'Uploading';

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _progressAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeInOut);
    _animCtrl.animateTo(_currentSpeed / 1200);
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  void _startTest() {
    setState(() {
      _isTesting = true;
      _status = 'Downloading...';
    });
    _animCtrl.reset();
    _animCtrl.animateTo(0.65, duration: const Duration(seconds: 2)).then((_) {
      setState(() {
        _currentSpeed = 650.0;
        _status = 'Uploading...';
      });
      _animCtrl.animateTo(0.35, duration: const Duration(seconds: 2)).then((_) {
        setState(() {
          _currentSpeed = 350.0;
          _status = 'Complete';
          _isTesting = false;
        });
      });
    });
  }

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
                      blurRadius: 1,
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
                title: 'Speed Test',
                onBack: () => context.router.navigate(HomeRoute()),

                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A2744),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF2A3A60),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.info_outline_rounded,
                          color: Color(0xFF8899BB),
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InfoChip(
                      icon: Icons.signal_cellular_alt_rounded,
                      label: 'Ping-165ms',
                      iconColor: const Color(0xFF5A7FFF),
                    ),
                    const SizedBox(width: 8),
                    InfoChip(
                      icon: Icons.flag,
                      label: 'United Stats',
                      customLeading: ClipOval(
                        child: Image.network(
                          "https://flagcdn.com/w40/us.png",
                          width: 20,
                          height: 20,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    InfoChip(
                      icon: Icons.wifi_rounded,
                      label: 'Jitter-165ms',
                      iconColor: const Color(0xFF8899BB),
                    ),
                  ],
                ),
              ),

              // ──Composant principal:  Gauge
              Expanded(
                child: Center(
                  child: AnimatedBuilder(
                    animation: _progressAnim,
                    builder: (_, _) => SpeedGauge(
                      value: _currentSpeed,
                      maxValue: 1200,
                      progress: _progressAnim.value,
                      statusLabel: _status,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 10,
                  children: [
                    Expanded(
                      child: SpeedResultItem(
                        label: 'Download',
                        value: '30.2',
                        unit: 'Mbps',
                      ),
                    ),

                    Expanded(
                      child: SpeedResultItem(
                        label: 'Ping',
                        value: '30.2',
                        unit: 'Mbps',
                      ),
                    ),

                    Expanded(
                      child: SpeedResultItem(
                        label: 'Upload',
                        value: '23.5',
                        unit: 'Mbps',
                        icon: Icons.arrow_upward_rounded,
                        iconColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: _isTesting ? null : _startTest,
                    child: AnimatedContainer(
                      width: double.infinity,
                      duration: const Duration(milliseconds: 300),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFF243566),
                          width: 1.5,
                        ),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFF3A4F88),
                            Colors.transparent,
                            Color(0xFF3A4F88),
                          ],
                        ),
                      ),

                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(13),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFF0A1020,
                              ).withValues(alpha: 0.6),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.topRight,
                            colors: [
                              Colors.transparent,
                              Colors.transparent,
                              Colors.transparent,
                              Colors.transparent,
                              Color(0xFF3A4F88),
                            ],
                          ),
                        ),

                        child: Center(
                          child: Text(
                            _isTesting ? 'Testing...' : 'Request Connection',
                            style: TextStyle(
                              color: _isTesting
                                  ? const Color(0xFF8899BB)
                                  : const Color(0xFFCCDDFF),
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ],
      ),
    );
  }
}
