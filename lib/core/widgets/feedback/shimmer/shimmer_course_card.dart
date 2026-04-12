import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';
import 'package:tutur_id_app_mobile/core/widgets/feedback/shimmer/shimmer_box.dart';
import 'package:tutur_id_app_mobile/core/widgets/feedback/shimmer/shimmer_wrapper.dart';

class ShimmerCourseCard extends StatelessWidget {
  const ShimmerCourseCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ShimmerWrapper(
      child: Container(
        padding: const EdgeInsets.all(AppSizes.p16),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: AppSizes.radius16,
        ),
        child: Row(
          children: [
            ShimmerBox.rounded(
              width: 64,
              height: 64,
              radius: AppSizes.radius12,
            ),
            AppSizes.gapH12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerBox(width: double.infinity, height: 14),
                  AppSizes.gapV8,
                  ShimmerBox.rounded(width: 140, height: 12),
                  AppSizes.gapV8,
                  ShimmerBox.rounded(width: 80, height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
