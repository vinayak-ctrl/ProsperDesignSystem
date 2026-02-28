import 'dart:async';

import 'package:flutter/material.dart';

import '../tokens/ds_motion.dart';

/// Direction from which the slide animation originates.
enum DSSlideDirection {
  /// Slides in from the top.
  up,

  /// Slides in from the bottom.
  down,

  /// Slides in from the left.
  left,

  /// Slides in from the right.
  right,
}

/// A widget that slides and fades in its child on mount.
///
/// Uses [DSMotion.fadeInDuration] and [DSMotion.fadeInCurve] by default.
/// The slide direction is configurable via [fromDirection].
///
/// Example:
/// ```dart
/// DSSlideFadeIn(
///   fromDirection: DSSlideDirection.up,
///   child: Text('Hello'),
/// )
///
/// DSSlideFadeIn(
///   fromDirection: DSSlideDirection.left,
///   delay: Duration(milliseconds: 120),
///   child: MyCard(),
/// )
/// ```
class DSSlideFadeIn extends StatefulWidget {
  const DSSlideFadeIn({
    required this.child,
    super.key,
    this.fromDirection = DSSlideDirection.up,
    this.delay = Duration.zero,
    this.duration,
    this.curve,
    this.slideOffset = 0.04,
  });

  /// The widget to animate.
  final Widget child;

  /// Direction from which the widget slides in.
  final DSSlideDirection fromDirection;

  /// Delay before the animation starts.
  final Duration delay;

  /// Override the default duration ([DSMotion.fadeInDuration]).
  final Duration? duration;

  /// Override the default curve ([DSMotion.fadeInCurve]).
  final Curve? curve;

  /// The fractional offset for the slide (default 0.04 = 4% of parent size).
  final double slideOffset;

  @override
  State<DSSlideFadeIn> createState() => _DSSlideFadeInState();
}

class _DSSlideFadeInState extends State<DSSlideFadeIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: widget.duration ?? DSMotion.fadeInDuration,
      vsync: this,
    );

    final curve = CurvedAnimation(
      parent: _controller,
      curve: widget.curve ?? DSMotion.fadeInCurve,
    );

    _opacity = curve;

    _slide = Tween<Offset>(
      begin: _beginOffset,
      end: Offset.zero,
    ).animate(curve);

    unawaited(_startAnimation());
  }

  Offset get _beginOffset {
    final d = widget.slideOffset;
    switch (widget.fromDirection) {
      case DSSlideDirection.up:
        return Offset(0, d);
      case DSSlideDirection.down:
        return Offset(0, -d);
      case DSSlideDirection.left:
        return Offset(d, 0);
      case DSSlideDirection.right:
        return Offset(-d, 0);
    }
  }

  Future<void> _startAnimation() async {
    if (widget.delay > Duration.zero) {
      await Future<void>.delayed(widget.delay);
      if (!mounted) return;
    }
    unawaited(_controller.forward());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SlideTransition(
        position: _slide,
        child: FadeTransition(
          opacity: _opacity,
          child: widget.child,
        ),
      );
}
