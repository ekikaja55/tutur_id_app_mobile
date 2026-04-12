import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tutur_id_app_mobile/core/logic/theme_provider.dart';
import 'package:tutur_id_app_mobile/core/theme/app_theme.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';
import 'package:tutur_id_app_mobile/core/widgets/layouts/drawer/header_drawer.dart';
import 'package:tutur_id_app_mobile/core/widgets/layouts/drawer/menu_item_drawer.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDark;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Drawer(
      width: 280,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(AppSizes.p32 - 4), // 28
          bottomRight: Radius.circular(AppSizes.p32 - 4),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeaderDrawer(
              isDark: isDark,
              colorScheme: colorScheme,
              textTheme: textTheme,
              themeProvider: themeProvider,
            ),
            AppSizes.gapV8,
            MenuItemDrawer(
              icon: Icons.settings_outlined,
              activeIcon: Icons.settings_rounded,
              label: 'Pengaturan',
              onTap: () => _handleNav(context),
            ),
            MenuItemDrawer(
              icon: Icons.card_membership_outlined,
              activeIcon: Icons.card_membership_rounded,
              label: 'Langganan',
              badge: 'PRO',
              onTap: () => _handleNav(context),
            ),
            MenuItemDrawer(
              icon: Icons.feedback_outlined,
              activeIcon: Icons.feedback_rounded,
              label: 'Kirim Masukan',
              onTap: () => _handleNav(context),
            ),
            MenuItemDrawer(
              icon: Icons.help_outline_rounded,
              activeIcon: Icons.help_rounded,
              label: 'Pusat Bantuan',
              onTap: () => _handleNav(context),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.p20,
                vertical: AppSizes.p12,
              ),
              child: const Divider(height: 1),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.p20),
              child: Text(
                'Versi 1.0.0',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.p16,
                0,
                AppSizes.p16,
                AppSizes.p20,
              ),
              child: OutlinedButton.icon(
                onPressed: () {
                  // TODO: logic logout
                },
                icon: const Icon(Icons.logout_rounded, size: 18),
                label: const Text('Keluar'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.colorError,
                  side: BorderSide(
                    color: AppTheme.colorError.withValues(alpha: 0.5),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: AppSizes.p12),
                  shape: RoundedRectangleBorder(
                    borderRadius: AppSizes.radius12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleNav(BuildContext context) => Navigator.pop(context);
}
