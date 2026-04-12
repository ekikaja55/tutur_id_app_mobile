import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';
import 'package:tutur_id_app_mobile/core/widgets/feedback/shimmer/shimmer_box.dart';
import 'package:tutur_id_app_mobile/core/widgets/feedback/shimmer/shimmer_wrapper.dart';

class ShimmerUserInfo extends StatelessWidget {
  const ShimmerUserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return ShimmerWrapper(
      child: Row(
        children: [
          ShimmerBox.circle(size: 40),
          AppSizes.gapH8,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ShimmerBox(width: 80, height: 12),
              AppSizes.gapV4,
              const ShimmerBox(width: 120, height: 14),
            ],
          ),
        ],
      ),
    );
  }
}
