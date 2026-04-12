import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/constants/app_sizes.dart';
import 'package:tutur_id_app_mobile/core/widgets/feedback/shimmer/shimmer_inherited.dart';

class ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(AppSizes.p8)),
  });

  factory ShimmerBox.rounded({
    required double width,
    required double height,
    BorderRadius? radius,
  }) => ShimmerBox(
    width: width,
    height: height,
    borderRadius: radius ?? AppSizes.radius8,
  );

  factory ShimmerBox.circle({required double size}) =>
      ShimmerBox(width: size, height: size, borderRadius: AppSizes.radiusMax);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = ShimmerInherited.of(context)?.progress ?? 0.0;

    final baseColor = isDark
        ? const Color(0xFF44444E)
        : const Color(0xFFEEEBF8);
    final highlightColor = isDark
        ? const Color(0xFF5A5A6E)
        : const Color(0xFFD4CFFF);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: LinearGradient(
          begin: Alignment(progress - 1, 0),
          end: Alignment(progress + 1, 0),
          colors: [baseColor, highlightColor, baseColor],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}
