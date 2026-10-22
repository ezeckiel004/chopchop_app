import 'package:flutter/material.dart';

/// Smooth, state-preserving animated tab switcher with directional cross-slide & fade.
/// Replaces the mechanical [IndexedStack] across bottom navigation shells.
class AnimatedTabStack extends StatefulWidget {
  final int index;
  final List<Widget> children;
  final Duration duration;

  const AnimatedTabStack({
    super.key,
    required this.index,
    required this.children,
    this.duration = const Duration(milliseconds: 280),
  });

  @override
  State<AnimatedTabStack> createState() => _AnimatedTabStackState();
}

class _AnimatedTabStackState extends State<AnimatedTabStack> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late int _currentIndex;
  int _previousIndex = 0;
  bool _isForward = true;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.index;
    _previousIndex = widget.index;
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.value = 1.0;
  }

  @override
  void didUpdateWidget(covariant AnimatedTabStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      _previousIndex = oldWidget.index;
      _currentIndex = widget.index;
      _isForward = widget.index > oldWidget.index;
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isAnimating = _controller.isAnimating;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final progress = _animation.value;
        final slideOffset = _isForward ? 0.08 : -0.08;

        return Stack(
          fit: StackFit.expand,
          children: widget.children.asMap().entries.map((entry) {
            final idx = entry.key;
            final child = entry.value;

            // When idle: show only current index
            if (!isAnimating) {
              final isCurrent = idx == _currentIndex;
              return Offstage(
                offstage: !isCurrent,
                child: TickerMode(
                  enabled: isCurrent,
                  child: child,
                ),
              );
            }

            // During animation: cross-animate previous and current tab
            if (idx == _currentIndex) {
              // Incoming tab
              return Offstage(
                offstage: false,
                child: TickerMode(
                  enabled: true,
                  child: FadeTransition(
                    opacity: _animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(slideOffset, 0),
                        end: Offset.zero,
                      ).animate(_animation),
                      child: child,
                    ),
                  ),
                ),
              );
            } else if (idx == _previousIndex) {
              // Outgoing tab
              final fadeOut = 1.0 - progress;
              return Offstage(
                offstage: false,
                child: TickerMode(
                  enabled: false,
                  child: Opacity(
                    opacity: fadeOut.clamp(0.0, 1.0),
                    child: Transform.translate(
                      offset: Offset(-slideOffset * progress * MediaQuery.of(context).size.width * 0.5, 0),
                      child: child,
                    ),
                  ),
                ),
              );
            }

            // Other offscreen tabs stay preserved in tree
            return Offstage(
              offstage: true,
              child: TickerMode(
                enabled: false,
                child: child,
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
