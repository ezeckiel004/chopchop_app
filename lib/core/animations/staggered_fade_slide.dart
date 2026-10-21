import 'package:flutter/material.dart';

class StaggeredFadeSlide extends StatelessWidget {
  final int index;
  final Widget child;
  final Duration duration;
  final Offset offset;

  const StaggeredFadeSlide({
    super.key,
    required this.index,
    required this.child,
    this.duration = const Duration(milliseconds: 350),
    this.offset = const Offset(0.0, 0.15),
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: duration + Duration(milliseconds: index * 60),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(
              offset.dx * (1.0 - value) * 100,
              offset.dy * (1.0 - value) * 100,
            ),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
