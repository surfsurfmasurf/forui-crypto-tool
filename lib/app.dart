import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'pages/hash_page.dart';
import 'pages/encrypt_page.dart';
import 'pages/keygen_page.dart';
import 'pages/base64_page.dart';
import 'pages/password_page.dart';
import 'pages/overview_page.dart';

/// Main app shell: FSidebar + content area
class App extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const App({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int _selectedIndex = 0;

  static const _menuItems = [
    _MenuItem(icon: Icons.dashboard_rounded, label: 'Overview'),
    _MenuItem(icon: Icons.tag_rounded, label: 'Hash'),
    _MenuItem(icon: Icons.lock_rounded, label: 'Encrypt'),
    _MenuItem(icon: Icons.key_rounded, label: 'Key Gen'),
    _MenuItem(icon: Icons.swap_horiz_rounded, label: 'Base64'),
    _MenuItem(icon: Icons.password_rounded, label: 'Password'),
  ];

  Widget _buildPage() {
    return switch (_selectedIndex) {
      0 => OverviewPage(onNavigate: (i) => setState(() => _selectedIndex = i)),
      1 => const HashPage(),
      2 => const EncryptPage(),
      3 => const KeygenPage(),
      4 => const Base64Page(),
      5 => const PasswordPage(),
      _ => const OverviewPage(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = theme.colors;

    return FScaffold(
      child: Row(
        children: [
          // === Sidebar ===
          Container(
            width: 220,
            decoration: BoxDecoration(
              border: Border(right: BorderSide(color: colors.border)),
            ),
            child: Column(
              children: [
                // Logo header
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: colors.primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.shield_rounded,
                          color: colors.primaryForeground,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CryptoTool',
                              style: theme.typography.base.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colors.foreground,
                              ),
                            ),
                            Text(
                              'forui edition',
                              style: theme.typography.xs.copyWith(
                                color: colors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                FDivider(),

                // Menu items
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    itemCount: _menuItems.length,
                    itemBuilder: (context, index) {
                      final item = _menuItems[index];
                      final isSelected = index == _selectedIndex;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: FTappable(
                          onPress: () => setState(() => _selectedIndex = index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected ? colors.secondary : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  item.icon,
                                  size: 18,
                                  color: isSelected
                                      ? colors.foreground
                                      : colors.mutedForeground,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  item.label,
                                  style: theme.typography.sm.copyWith(
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: isSelected
                                        ? colors.foreground
                                        : colors.mutedForeground,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Theme toggle footer
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        widget.isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                        size: 16,
                        color: colors.mutedForeground,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.isDark ? 'Dark' : 'Light',
                        style: theme.typography.xs.copyWith(
                          color: colors.mutedForeground,
                        ),
                      ),
                      const Spacer(),
                      FSwitch(
                        value: widget.isDark,
                        onChange: (_) => widget.onToggleTheme(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // === Main content ===
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _buildPage(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  const _MenuItem({required this.icon, required this.label});
}
