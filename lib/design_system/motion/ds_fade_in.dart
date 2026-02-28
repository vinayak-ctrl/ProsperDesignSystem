import 'dart:async';

import 'package:flutter/material.dart';

import '../tokens/ds_motion.dart';

/// A widget that fades in its child on mount.
///
/// Uses [DSMotion.fadeInDuration] and [DSMotion.fadeInCurve] by default.
/// Supports an optional [delay] before the animation starts and a [curve]
/// override.
///
/// Example:
/// ```dart
/// DSFadeIn(
///   child: Text('Hello'),
/// )
///
/// DSFadeIn(
///   delay: Duration(milliseconds: 120),
///   curve: DSMotion.curveEmphasized,
///   child: MyCard(),
/// )
/// ```
class DSFadeIn extends StatefulWidget {
  const DSFadeIn({
    required this.child,
    super.key,
    this.delay = Duration.zero,
    this.duration,
    this.curve,
  });

  /// The widget to fade in.
  final Widget child;

  /// Delay before the fade-in animation starts.
  final Duration delay;

  /// Override the default fade-in duration ([DSMotion.fadeInDuration]).
  final Duration? duration;

  /// Override the default fade-in curve ([DSMotion.fadeInCurve]).
  final Curve? curve;

  @override
  State<DSFadeIn> createState() => _DSFadeInState();
}

class _DSFadeInState extends State<DSFadeIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: widget.duration ?? DSMotion.fadeInDuration,
      vsync: this,
    );

    _opacity = CurvedAnimation(
      parent: _controller,
      curve: widget.curve ?? DSMotion.fadeInCurve,
    );

    unawaited(_startAnimation());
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
  Widget build(BuildContext context) => FadeTransition(
        opacity: _opacity,
        child: widget.child,
      );
}
