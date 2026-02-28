import 'package:flutter/material.dart';

import '../tokens/ds_motion.dart';

/// A custom [PageRouteBuilder] that uses [DSMotion.pageEnterDuration] and
/// [DSMotion.pageEnterCurve] for the forward transition and
/// [DSMotion.pageExitDuration] / [DSMotion.pageExitCurve] for the reverse.
///
/// The transition slides up + fades (subtle iOS-like, 0.04 offset).
///
/// Example:
/// ```dart
/// Navigator.of(context).push(
///   DSPageRoute(builder: (context) => NextScreen()),
/// );
/// ```
class DSPageRoute<T> extends PageRouteBuilder<T> {
  DSPageRoute({
    required this.builder,
    super.settings,
    this.enterDuration,
    this.exitDuration,
    this.enterCurve,
    this.exitCurve,
  }) : super(
          transitionDuration:
              enterDuration ?? DSMotion.pageEnterDuration,
          reverseTransitionDuration:
              exitDuration ?? DSMotion.pageExitDuration,
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder:
              (context, animation, secondaryAnimation, child) {
            final effectiveEnterCurve =
                enterCurve ?? DSMotion.pageEnterCurve;
            final effectiveExitCurve =
                exitCurve ?? DSMotion.pageExitCurve;

            // Use the correct curve depending on whether we're
            // going forward or in reverse.
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: effectiveEnterCurve,
              reverseCurve: effectiveExitCurve,
            );

            final slideAnimation = Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(curvedAnimation);

            final fadeAnimation = curvedAnimation;

            return SlideTransition(
              position: slideAnimation,
              child: FadeTransition(
                opacity: fadeAnimation,
                child: child,
              ),
            );
          },
        );

  /// Builder for the destination page.
  final WidgetBuilder builder;

  /// Override the enter transition duration.
  final Duration? enterDuration;

  /// Override the exit (reverse) transition duration.
  final Duration? exitDuration;

  /// Override the enter transition curve.
  final Curve? enterCurve;

  /// Override the exit (reverse) transition curve.
  final Curve? exitCurve;
}
