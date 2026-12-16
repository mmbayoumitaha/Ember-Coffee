import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../core/widgets/ember_button.dart';
import '../../core/widgets/ember_snack.dart';
import '../../core/widgets/ember_switch.dart';
import '../../core/widgets/hairline.dart';
import '../../core/widgets/initials_avatar.dart';
import '../../core/widgets/round_icon_button.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _logOut(BuildContext context) async {
    await context.read<AuthProvider>().signOut();
    if (!context.mounted) return;
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.arrow_back,
                    tooltip: 'Back',
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 16),
                  Text('SETTINGS', style: AppText.headlineMd),
                ],
              ),
            ),
            const Hairline(),
            Expanded(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      children: [
                        InitialsAvatar(name: user?.name ?? '', size: 56),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (user?.name ?? 'GUEST').toUpperCase(),
                                style: AppText.titleLg,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                user?.email ?? '',
                                style: AppText.bodySm,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Hairline(),
                  _NavRow(
                    icon: Icons.person_outline,
                    label: 'ACCOUNT',
                    onTap: () => _showAccount(context),
                  ),
                  _NavRow(
                    icon: Icons.local_shipping_outlined,
                    label: 'SHIPPING ADDRESS',
                    onTap: () => showEmberSnack(context, 'Coming soon'),
                  ),
                  _NavRow(
                    icon: Icons.credit_card,
                    label: 'PAYMENT METHODS',
                    onTap: () => showEmberSnack(context, 'Coming soon'),
                  ),
                  _NavRow(
                    icon: Icons.notifications_none,
                    label: 'NOTIFICATIONS',
                    onTap: () => showEmberSnack(context, 'Coming soon'),
                  ),
                  _NavRow(
                    icon: Icons.autorenew,
                    label: 'SUBSCRIPTION PLAN',
                    onTap: () => Navigator.of(context)
                        .pushNamed(AppRoutes.subscription),
                  ),
                  _ToggleRow(
                    label: 'AUTO RENEW',
                    value: settings.autoRenew,
                    onChanged: settings.setAutoRenew,
                  ),
                  _ToggleRow(
                    label: 'NOTIFICATIONS',
                    value: settings.notifications,
                    onChanged: settings.setNotifications,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: EmberButton(
                label: 'LOG OUT',
                style: EmberButtonStyle.danger,
                onPressed: () => _logOut(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAccount(BuildContext context) {
    final user = context.read<AuthProvider>().user;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('ACCOUNT'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('NAME', style: AppText.labelMd),
            const SizedBox(height: 4),
            Text(user?.name ?? '-',
                style: AppText.bodyMd.copyWith(color: AppColors.onSurface)),
            const SizedBox(height: 16),
            Text('EMAIL', style: AppText.labelMd),
            const SizedBox(height: 4),
            Text(user?.email ?? '-',
                style: AppText.bodyMd.copyWith(color: AppColors.onSurface)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text('CLOSE',
                style: AppText.labelMd.copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

class _NavRow extends StatelessWidget {
  const _NavRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              height: 56,
              child: Row(
                children: [
                  Icon(icon, size: 20, color: AppColors.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Expanded(child: Text(label, style: AppText.labelLg)),
                  const Icon(Icons.chevron_right,
                      size: 20, color: AppColors.onSurfaceVariant),
                ],
              ),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Hairline(),
        ),
      ],
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                Expanded(child: Text(label, style: AppText.labelLg)),
                EmberSwitch(value: value, onChanged: onChanged),
              ],
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Hairline(),
        ),
      ],
    );
  }
}
