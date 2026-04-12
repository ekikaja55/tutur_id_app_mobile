import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';
import 'package:tutur_id_app_mobile/core/widgets/feedback/shimmer/shimmer_box.dart';
import 'package:tutur_id_app_mobile/core/widgets/feedback/shimmer/shimmer_wrapper.dart';

class ShimmerTextRow extends StatelessWidget {
  const ShimmerTextRow({super.key});

  @override
  Widget build(BuildContext context) {
    return ShimmerWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ShimmerBox(width: 180, height: 16),
          AppSizes.gapV8,
          const ShimmerBox(width: 260, height: 12),
        ],
      ),
    );
  }
}
