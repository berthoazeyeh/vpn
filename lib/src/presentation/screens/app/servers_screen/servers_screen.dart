import 'package:flutter/material.dart';
import 'package:vpn_app/src/domain/models/server_model.dart';
import 'package:vpn_app/src/presentation/helpers/dimentions.dart';
import 'package:vpn_app/src/router/app_router.dart';
import 'package:vpn_app/vpn_app.dart';

import 'widgets/server_list_item.dart';
import 'widgets/vpn_app_bar.dart';

class VpnSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final String hint;

  const VpnSearchBar({super.key, this.onChanged, this.hint = 'Search'});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: VpnColors.bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: VpnColors.cardBorder, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: onChanged,
              style: const TextStyle(
                color: VpnColors.textPrimary,
                fontSize: 14,
              ),
              decoration: InputDecoration(
                fillColor: VpnColors.bg,

                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: VpnColors.textSub,
                  size: 20,
                ),
                suffixIcon: GestureDetector(
                  onTap: () {},
                  child: const Icon(
                    Icons.mic,
                    color: VpnColors.textSub,
                    size: 22,
                  ),
                ),
                hintText: hint,
                hintStyle: GoogleFonts.libreBaskerville(
                  color: VpnColors.textPrimary,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
//  COMPOSANT — Tabs Recommended / Global
// ============================================================
class VpnTabBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final List<String> tabs;

  const VpnTabBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    required this.tabs,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: VpnColors.bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VpnColors.cardBorder, width: 1),
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final isSelected = i == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? VpnColors.card : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    tabs[i],
                    style: GoogleFonts.libreBaskerville(
                      color: isSelected ? Colors.white : VpnColors.textSub,
                      fontSize: 13,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

@RoutePage()
class SelectServerScreen extends StatefulWidget {
  const SelectServerScreen({super.key});

  @override
  State<SelectServerScreen> createState() => _SelectServerScreenState();
}

class _SelectServerScreenState extends State<SelectServerScreen> {
  int _tabIndex = 0;
  bool _autoSelection = true;
  String _searchQuery = '';
  int _connectedIndex = 1;
  final List<ServerModel> _servers = const [
    ServerModel(
      name: 'Germany',
      countryCode: 'de',
      locationCount: 44,
      pingMs: 99,
    ),
    ServerModel(
      name: 'United Kingdom',
      countryCode: 'gb',
      locationCount: 18,
      pingMs: 543,
      isConnected: true,
    ),
    ServerModel(
      name: 'Australia',
      countryCode: 'au',
      locationCount: 46,
      pingMs: 543,
    ),
    ServerModel(
      name: 'England',
      countryCode: 'gb',
      locationCount: 40,
      pingMs: 543,
    ),
    ServerModel(
      name: 'United States',
      countryCode: 'us',
      locationCount: 52,
      pingMs: 120,
    ),
    ServerModel(
      name: 'Japan',
      countryCode: 'jp',
      locationCount: 22,
      pingMs: 280,
    ),
    ServerModel(
      name: 'Singapore',
      countryCode: 'sg',
      locationCount: 15,
      pingMs: 90,
    ),
    ServerModel(
      name: 'Canada',
      countryCode: 'ca',
      locationCount: 30,
      pingMs: 180,
    ),
    ServerModel(
      name: 'France',
      countryCode: 'fr',
      locationCount: 28,
      pingMs: 210,
    ),
    ServerModel(
      name: 'Netherlands',
      countryCode: 'nl',
      locationCount: 20,
      pingMs: 150,
    ),
  ];

  List<ServerModel> get _filtered {
    final list = List<ServerModel>.from(_servers);
    for (int i = 0; i < list.length; i++) {
      list[i] = ServerModel(
        name: list[i].name,
        countryCode: list[i].countryCode,
        locationCount: list[i].locationCount,
        pingMs: list[i].pingMs,
        isConnected: i == _connectedIndex,
      );
    }
    if (_searchQuery.isEmpty) return list;
    return list
        .where((s) => s.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VpnColors.bg,
      // appBar: VpnAppBar(title: 'Select server'),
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
          SafeArea(
            child: Column(
              children: [
                VpnAppBar(
                  title: 'Select server',
                  onBack: () => context.router.navigate(HomeRoute()),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 8, 15, 12),
                  child: Column(
                    children: [
                      VpnSearchBar(
                        hint: 'Search',
                        onChanged: (v) => setState(() => _searchQuery = v),
                      ),

                      const SizedBox(height: 12),

                      VpnTabBar(
                        selectedIndex: _tabIndex,
                        onTap: (i) => setState(() => _tabIndex = i),
                        tabs: const ['Recommended', 'Global'],
                      ),

                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 3,
                          vertical: 2,
                        ),

                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: VpnColors.accent.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.sync_alt_rounded,
                                color: VpnColors.accent,
                                size: 16,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Auto Selection',
                              style: GoogleFonts.libreBaskerville(
                                color: VpnColors.textPrimary,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Spacer(),
                            Transform.scale(
                              scale: 0.8,
                              child: Switch(
                                value: _autoSelection,
                                onChanged: (v) =>
                                    setState(() => _autoSelection = v),
                                activeThumbColor: Colors.white,
                                activeTrackColor: VpnColors.accent,
                                inactiveThumbColor: VpnColors.textMuted,
                                inactiveTrackColor: VpnColors.cardBorder,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 14),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: VpnColors.card.withValues(alpha: .902),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 14),
                        Container(
                          height: 4,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        // Titre section
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18.0),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Select server',
                              style: GoogleFonts.libreBaskerville(
                                color: VpnColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: _filtered.length,
                            itemBuilder: (_, i) {
                              final server = _filtered[i];
                              return ServerListItem(
                                server: server,
                                onConnect: () {
                                  setState(() {
                                    final originalIndex = _servers.indexWhere(
                                      (s) => s.name == server.name,
                                    );
                                    _connectedIndex =
                                        _connectedIndex == originalIndex
                                        ? -1
                                        : originalIndex;
                                  });
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
