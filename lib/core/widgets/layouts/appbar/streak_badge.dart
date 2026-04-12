import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';

class StreakBadge extends StatelessWidget {
  final ColorScheme colorScheme;
  const StreakBadge({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.8, end: 1.0),
      duration: const Duration(milliseconds: 500),
      curve: Curves.elasticOut,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.p12,
          vertical: AppSizes.p4,
        ),
        decoration: BoxDecoration(
          color: colorScheme.primaryContainer,
          borderRadius: AppSizes.radiusMax,
          border: Border.all(
            color: colorScheme.primary.withValues(alpha: 0.25),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🔥', style: TextStyle(fontSize: 14)),
            AppSizes.gapH4,
            Text(
              '7',
              style: TextStyle(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
