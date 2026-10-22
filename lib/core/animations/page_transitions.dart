import 'package:flutter/material.dart';

/// Universal Page Transitions Builder that applies to all routes in the app
class ChopChopPageTransitionsBuilder extends PageTransitionsBuilder {
  const ChopChopPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    final secondaryCurvedAnimation = CurvedAnimation(
      parent: secondaryAnimation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0.06, 0.0),
        end: Offset.zero,
      ).animate(curvedAnimation),
      child: FadeTransition(
        opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
        child: FadeTransition(
          opacity: Tween<double>(begin: 1.0, end: 0.92).animate(secondaryCurvedAnimation),
          child: child,
        ),
      ),
    );
  }
}

/// Standalone route builder for explicit custom page pushes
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
              reverseCurve: Curves.easeInCubic,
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
          reverseTransitionDuration: const Duration(milliseconds: 260),
        );
}
