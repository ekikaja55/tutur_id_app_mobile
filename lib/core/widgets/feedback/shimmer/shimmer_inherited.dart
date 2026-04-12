import 'package:flutter/material.dart';

class ShimmerInherited extends InheritedWidget {
  final double progress;
  const ShimmerInherited({
    super.key,
    required this.progress,
    required super.child,
  });

  static ShimmerInherited? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ShimmerInherited>();

  @override
  bool updateShouldNotify(ShimmerInherited old) => progress != old.progress;
}
