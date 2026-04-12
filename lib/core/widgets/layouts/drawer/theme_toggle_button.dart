import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';

class ThemeToggleButton extends StatelessWidget {
  final bool isDark;
  final ColorScheme colorScheme;
  final VoidCallback onTap;

  const ThemeToggleButton({
    super.key,
    required this.isDark,
    required this.colorScheme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: colorScheme.surface.withValues(alpha: 0.6),
          borderRadius: AppSizes.radius12,
          border: Border.all(
            color: colorScheme.onPrimaryContainer.withValues(alpha: 0.2),
          ),
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, anim) => RotationTransition(
              turns: CurvedAnimation(parent: anim, curve: Curves.easeInOut),
              child: FadeTransition(opacity: anim, child: child),
            ),
            child: Icon(
              isDark ? Icons.wb_sunny_rounded : Icons.nights_stay_rounded,
              key: ValueKey(isDark),
              size: 20,
              color: isDark ? Colors.amber : colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
