import 'package:flutter/material.dart';

/// Universal Page Transitions Builder that applies to all routes in the app.
/// Produces a modern shared-axis depth slide & scale transition.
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
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeInQuart,
    );

    final secondaryCurvedAnimation = CurvedAnimation(
      parent: secondaryAnimation,
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeInQuart,
    );

    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0.12, 0.0),
        end: Offset.zero,
      ).animate(curvedAnimation),
      child: FadeTransition(
        opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.95, end: 1.0).animate(curvedAnimation),
          child: FadeTransition(
            opacity: Tween<double>(begin: 1.0, end: 0.88).animate(secondaryCurvedAnimation),
            child: ScaleTransition(
              scale: Tween<double>(begin: 1.0, end: 0.96).animate(secondaryCurvedAnimation),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Standalone route builder for explicit custom page pushes with premium depth
class FadeSlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget pageChild;

  FadeSlidePageRoute({Widget? child, Widget? page})
      : pageChild = (child ?? page)!,
        super(
          pageBuilder: (context, animation, secondaryAnimation) => child ?? page!,
          transitionsBuilder: (context, animation, secondaryAnimation, childWidget) {
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutQuart,
              reverseCurve: Curves.easeInQuart,
            );

            final secondaryCurvedAnimation = CurvedAnimation(
              parent: secondaryAnimation,
              curve: Curves.easeOutQuart,
              reverseCurve: Curves.easeInQuart,
            );

            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.12, 0.0),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: FadeTransition(
                opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.95, end: 1.0).animate(curvedAnimation),
                  child: FadeTransition(
                    opacity: Tween<double>(begin: 1.0, end: 0.88).animate(secondaryCurvedAnimation),
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 1.0, end: 0.96).animate(secondaryCurvedAnimation),
                      child: childWidget,
                    ),
                  ),
                ),
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 340),
          reverseTransitionDuration: const Duration(milliseconds: 280),
        );
}
