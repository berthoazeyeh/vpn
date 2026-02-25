import 'package:flutter/material.dart';
import 'package:vpn_app/src/router/app_router.dart';
import 'package:vpn_app/vpn_app.dart';

@RoutePage()
class EntryScreen extends StatefulWidget {
  const EntryScreen({super.key});

  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen>
    with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();

    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    await Future.delayed(const Duration(seconds: 2), () {});
    if (mounted) {
      context.router.replaceAll([const MainShellRoute()]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.cs;
    final isDark = context.isDark;

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    colorScheme.surface,
                    colorScheme.primaryContainer.withValues(alpha: 0.1),
                    context.theme.scaffoldBackgroundColor,
                  ]
                : [
                    context.theme.scaffoldBackgroundColor,
                    colorScheme.primaryContainer.withValues(alpha: 0.3),
                    colorScheme.surface,
                  ],
          ),
        ),
        child: Stack(children: [
           
          ],
        ),
      ),
    );
  }
}
