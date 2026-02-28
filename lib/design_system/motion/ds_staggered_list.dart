import 'package:flutter/material.dart';

import '../tokens/ds_motion.dart';
import 'ds_slide_fade_in.dart';

/// A widget that staggers the entrance animation of a list of children.
///
/// Each child is wrapped in a [DSSlideFadeIn] with an incremental delay
/// based on [staggerDelay] (default [DSMotion.staggerDelay]).
///
/// Example:
/// ```dart
/// DSStaggeredList(
///   children: [
///     CardWidget(title: 'First'),
///     CardWidget(title: 'Second'),
///     CardWidget(title: 'Third'),
///   ],
/// )
/// ```
class DSStaggeredList extends StatefulWidget {
  const DSStaggeredList({
    required this.children,
    super.key,
    this.staggerDelay,
    this.duration,
    this.curve,
    this.fromDirection = DSSlideDirection.up,
    this.slideOffset = 0.04,
  });

  /// The list of children to stagger.
  final List<Widget> children;

  /// Delay between each child's animation start (default [DSMotion.staggerDelay]).
  final Duration? staggerDelay;

  /// Override the default animation duration for each child.
  final Duration? duration;

  /// Override the default curve for each child.
  final Curve? curve;

  /// Direction from which children slide in.
  final DSSlideDirection fromDirection;

  /// The fractional offset for the slide.
  final double slideOffset;

  @override
  State<DSStaggeredList> createState() => DSStaggeredListState();
}

class DSStaggeredListState extends State<DSStaggeredList> {
  Key _listKey = UniqueKey();

  /// Replays the staggered entrance animation.
  void replay() {
    setState(() {
      _listKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    final delay = widget.staggerDelay ?? DSMotion.staggerDelay;

    return Column(
      key: _listKey,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < widget.children.length; i++)
          DSSlideFadeIn(
            fromDirection: widget.fromDirection,
            delay: delay * i,
            duration: widget.duration,
            curve: widget.curve,
            slideOffset: widget.slideOffset,
            child: widget.children[i],
          ),
      ],
    );
  }
}
