import 'package:flutter/material.dart';

class FadeSlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget pageChild;

  FadeSlidePageRoute({Widget? child, Widget? page})
      : pageChild = (child ?? page)!,
        super(
          pageBuilder: (context, animation, secondaryAnimation) => child ?? page!,
          transitionsBuilder: (context, animation, secondaryAnimation, childWidget) {
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            );

            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.08, 0.0),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: FadeTransition(
                opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
                child: childWidget,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 320),
        );
}
