import 'package:flutter/material.dart';

import '../tokens/ds_motion.dart';

/// A widget that scales down on press and bounces back on release.
///
/// Uses [DSMotion.buttonFeedbackDuration] and [DSMotion.buttonFeedbackCurve]
/// by default. The scale-down amount is configurable via [scaleDown].
///
/// Example:
/// ```dart
/// DSAnimatedPress(
///   onTap: () => print('tapped'),
///   child: MyCard(),
/// )
///
/// DSAnimatedPress(
///   scaleDown: 0.95,
///   onTap: () => navigateSomewhere(),
///   child: MyButton(),
/// )
/// ```
class DSAnimatedPress extends StatefulWidget {
  const DSAnimatedPress({
    required this.child,
    super.key,
    this.onTap,
    this.scaleDown = 0.97,
    this.duration,
    this.curve,
  });

  /// The widget to wrap with press animation.
  final Widget child;

  /// Callback invoked on tap.
  final VoidCallback? onTap;

  /// The scale factor when pressed (default 0.97).
  final double scaleDown;

  /// Override the default animation duration ([DSMotion.buttonFeedbackDuration]).
  final Duration? duration;

  /// Override the default animation curve ([DSMotion.buttonFeedbackCurve]).
  final Curve? curve;

  @override
  State<DSAnimatedPress> createState() => _DSAnimatedPressState();
}

class _DSAnimatedPressState extends State<DSAnimatedPress>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: widget.duration ?? DSMotion.buttonFeedbackDuration,
      vsync: this,
    );

    _scale = Tween<double>(
      begin: 1,
      end: widget.scaleDown,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve ?? DSMotion.buttonFeedbackCurve,
      ),
    );
  }

  void _onTapDown(TapDownDetails _) {
    _controller.forward();
  }

  void _onTapUp(TapUpDetails _) {
    _controller.reverse();
    widget.onTap?.call();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: ScaleTransition(
          scale: _scale,
          child: widget.child,
        ),
      );
}
