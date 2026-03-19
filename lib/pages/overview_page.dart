import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

class OverviewPage extends StatelessWidget {
  final void Function(int)? onNavigate;
  const OverviewPage({super.key, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = theme.colors;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          FHeader(title: Text('Dashboard')),
          const SizedBox(height: 8),
          Text(
            'Cryptographic toolkit powered by forui components',
            style: theme.typography.sm.copyWith(color: colors.mutedForeground),
          ),
          const SizedBox(height: 28),

          // Stats row
          Row(
            children: [
              _StatCard(
                colors: colors,
                theme: theme,
                icon: Icons.functions_rounded,
                label: 'Hash Algorithms',
                value: '5',
                color: Colors.blue,
              ),
              const SizedBox(width: 16),
              _StatCard(
                colors: colors,
                theme: theme,
                icon: Icons.lock_rounded,
                label: 'Cipher Methods',
                value: '2',
                color: Colors.green,
              ),
              const SizedBox(width: 16),
              _StatCard(
                colors: colors,
                theme: theme,
                icon: Icons.key_rounded,
                label: 'Key Sizes',
                value: '4',
                color: Colors.orange,
              ),
              const SizedBox(width: 16),
              _StatCard(
                colors: colors,
                theme: theme,
                icon: Icons.shield_rounded,
                label: 'Security Level',
                value: 'High',
                color: Colors.purple,
              ),
            ].map((e) => Expanded(child: e)).toList(),
          ),
          const SizedBox(height: 28),

          // Tool cards grid
          Text(
            'Tools',
            style: theme.typography.lg.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.foreground,
            ),
          ),
          const SizedBox(height: 16),

          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.8,
            children: [
              _ToolCard(
                colors: colors, theme: theme,
                icon: Icons.tag_rounded,
                title: 'Hash',
                description: 'MD5, SHA-1, SHA-256, SHA-384, SHA-512 hash digests with HMAC support',
                badgeText: '5 algos',
                badgeColor: Colors.blue,
                onTap: () => onNavigate?.call(1),
              ),
              _ToolCard(
                colors: colors, theme: theme,
                icon: Icons.lock_rounded,
                title: 'Encrypt / Decrypt',
                description: 'XOR symmetric encryption with custom key. Encode and decode messages securely',
                badgeText: 'AES-like',
                badgeColor: Colors.green,
                onTap: () => onNavigate?.call(2),
              ),
              _ToolCard(
                colors: colors, theme: theme,
                icon: Icons.key_rounded,
                title: 'Key Generator',
                description: 'Generate cryptographic keys in Hex or Base64 format with custom byte lengths',
                badgeText: 'CSPRNG',
                badgeColor: Colors.orange,
                onTap: () => onNavigate?.call(3),
              ),
              _ToolCard(
                colors: colors, theme: theme,
                icon: Icons.swap_horiz_rounded,
                title: 'Base64',
                description: 'Encode and decode text using standard Base64 and URL-safe Base64 variants',
                badgeText: 'Encode',
                badgeColor: Colors.teal,
                onTap: () => onNavigate?.call(4),
              ),
              _ToolCard(
                colors: colors, theme: theme,
                icon: Icons.password_rounded,
                title: 'Password Generator',
                description: 'Create strong passwords with customizable rules. Measures password strength live',
                badgeText: 'Secure',
                badgeColor: Colors.purple,
                onTap: () => onNavigate?.call(5),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // Info alert
          FAlert(
            icon: Icon(Icons.info_outline_rounded),
            title: Text('Built with forui'),
            subtitle: Text(
              'This app showcases 15+ forui widgets: FSidebar, FCard, FTextField, FButton, FTabs, '
              'FAlert, FBadge, FSwitch, FDivider, FHeader, FProgress, FTooltip, and more.',
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final FColors colors;
  final FThemeData theme;
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.colors,
    required this.theme,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return FCard.raw(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                const Spacer(),
                Text(
                  value,
                  style: theme.typography.xl2.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.foreground,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: theme.typography.xs.copyWith(
                color: colors.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  final FColors colors;
  final FThemeData theme;
  final IconData icon;
  final String title;
  final String description;
  final String badgeText;
  final Color badgeColor;
  final VoidCallback? onTap;

  const _ToolCard({
    required this.colors,
    required this.theme,
    required this.icon,
    required this.title,
    required this.description,
    required this.badgeText,
    required this.badgeColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FTappable(
      onPress: onTap,
      child: FCard.raw(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 20, color: colors.foreground),
                  const SizedBox(width: 10),
                  Text(
                    title,
                    style: theme.typography.base.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.foreground,
                    ),
                  ),
                  const Spacer(),
                  FBadge(label: Text(badgeText)),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: theme.typography.xs.copyWith(
                  color: colors.mutedForeground,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
