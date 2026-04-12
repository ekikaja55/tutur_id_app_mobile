import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';

class MenuItemDrawer extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String? badge;
  final VoidCallback onTap;

  const MenuItemDrawer({
    super.key,
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.p12,
        vertical: 2,
      ),
      child: ListTile(
        leading: Icon(icon, color: colorScheme.onSurfaceVariant, size: 22),
        title: Text(
          label,
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurface,
          ),
        ),
        trailing: badge != null
            ? Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.p8,
                  vertical: AppSizes.p4,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colorScheme.primary, colorScheme.secondary],
                  ),
                  borderRadius: AppSizes.radiusMax,
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              )
            : null,
        shape: RoundedRectangleBorder(borderRadius: AppSizes.radius12),
        onTap: onTap,
        hoverColor: colorScheme.primaryContainer.withValues(alpha: 0.3),
        splashColor: colorScheme.primary.withValues(alpha: 0.08),
      ),
    );
  }
}
