import 'package:flutter/material.dart';
import 'package:vpn_app/src/domain/models/server_model.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';

class ServerListItem extends StatelessWidget {
  final ServerModel server;
  final VoidCallback onConnect;

  const ServerListItem({
    super.key,
    required this.server,
    required this.onConnect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: server.isConnected
            ? VpnColors.accent.withValues(alpha: 0.08)
            : VpnColors.card.withValues(alpha: .02),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: server.isConnected
              ? VpnColors.accent.withValues(alpha: 0.35)
              : VpnColors.cardBorder,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 42,
            height: 42,
            child: Center(
              child: CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(
                  "https://flagcdn.com/w40/${server.countryCode.toLowerCase()}.png",
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  server.name,
                  style: const TextStyle(
                    color: VpnColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '${server.locationCount} Location',
                      style: const TextStyle(
                        color: VpnColors.textSub,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(width: 10),
                    _PingIndicator(pingMs: server.pingMs),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onConnect,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: server.isConnected ? VpnColors.red : VpnColors.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: server.isConnected
                      ? VpnColors.red
                      : VpnColors.cardBorder,
                  width: 1,
                ),
              ),
              child: Text(
                server.isConnected ? 'Disconnect' : 'Connect',
                style: TextStyle(
                  color: server.isConnected ? Colors.white : VpnColors.textSub,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PingIndicator extends StatelessWidget {
  final int pingMs;
  const _PingIndicator({required this.pingMs});

  Color get _color {
    if (pingMs < 100) return VpnColors.green;
    if (pingMs < 300) return VpnColors.gold;
    return VpnColors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ...List.generate(4, (i) {
          final filled =
              i <
              (pingMs < 100
                  ? 4
                  : pingMs < 300
                  ? 3
                  : 2);
          return Container(
            width: 3,
            height: 6.0 + (i) * 3.0,
            margin: const EdgeInsets.only(right: 2),
            decoration: BoxDecoration(
              color: filled ? _color : VpnColors.textMuted,
              borderRadius: BorderRadius.circular(1),
            ),
          );
        }),
        const SizedBox(width: 4),
        Text(
          '${pingMs}ms',
          style: const TextStyle(color: VpnColors.textSub, fontSize: 11),
        ),
      ],
    );
  }
}
