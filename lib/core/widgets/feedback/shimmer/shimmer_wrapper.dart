import 'package:flutter/material.dart';
import 'package:tutur_id_app_mobile/core/widgets/feedback/shimmer/shimmer_inherited.dart';

/// Widget shimmer loading tanpa package eksternal.
///
/// Contoh penggunaan:
/// ```dart
/// ShimmerBox(width: double.infinity, height: 80)
/// ShimmerBox.rounded(width: 200, height: 20, radius: AppSizes.radius8)
/// ShimmerBox.circle(size: 44)
///
/// ShimmerWrapper(child: Column(...))
/// ```

class ShimmerWrapper extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const ShimmerWrapper({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1400),
  });

  @override
  State<ShimmerWrapper> createState() => _ShimmerWrapperState();
}

class _ShimmerWrapperState extends State<ShimmerWrapper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
    _animation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) =>
          ShimmerInherited(progress: _animation.value, child: widget.child),
    );
  }
}
