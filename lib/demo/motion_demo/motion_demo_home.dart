import 'package:flutter/material.dart';
import 'package:prosper_design_system/demo/motion_demo/fade_slide_demo.dart';
import 'package:prosper_design_system/demo/motion_demo/list_animation_demo.dart';
import 'package:prosper_design_system/demo/motion_demo/micro_interaction_demo.dart';
import 'package:prosper_design_system/demo/motion_demo/page_transition_demo.dart';
import 'package:prosper_design_system/design_system/design_system.dart';

/// Home screen for all motion demos.
///
/// Lists each demo as a card using [DSAnimatedPress] and
/// [DSStaggeredList] for the entrance animation.
class MotionDemoHome extends StatelessWidget {
  const MotionDemoHome({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    final demos = <_DemoEntry>[
      _DemoEntry(
        title: 'Page Transitions',
        subtitle: 'Slide + fade with standard vs emphasized curves',
        builder: (_) => const PageTransitionDemo(),
      ),
      _DemoEntry(
        title: 'List Animations',
        subtitle: 'Staggered entrance with replay',
        builder: (_) => const ListAnimationDemo(),
      ),
      _DemoEntry(
        title: 'Micro Interactions',
        subtitle: 'Animated press with different scales & durations',
        builder: (_) => const MicroInteractionDemo(),
      ),
      _DemoEntry(
        title: 'Fade & Slide Curves',
        subtitle: 'Side-by-side curve comparisons with replay',
        builder: (_) => const FadeSlideDemo(),
      ),
    ];

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: colors.bgPrimary,
        title: Text(
          'Motion Design System',
          style: typography.headingSmall.copyWith(color: colors.textPrimary),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: DSEdgeInsets.symmetric(
            horizontal: DS.space.lg,
            vertical: DS.space.md,
          ),
          child: DSStaggeredList(
            children: [
              for (final demo in demos)
                Padding(
                  padding: EdgeInsets.only(bottom: DS.space.sm),
                  child: DSAnimatedPress(
                    onTap: () {
                      Navigator.of(context).push(
                        DSPageRoute(builder: demo.builder),
                      );
                    },
                    child: _DemoCard(entry: demo),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DemoCard extends StatelessWidget {
  const _DemoCard({required this.entry});

  final _DemoEntry entry;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.card,
      decoration: BoxDecoration(
        color: colors.bgSecondary,
        borderRadius: DSBorderRadius.xl,
        border: Border.all(color: colors.borderPrimary),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: typography.lineDefaultBold.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                SizedBox(height: DS.space.xs2),
                Text(
                  entry.subtitle,
                  style: typography.lineSmallRegular.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: DS.space.xs),
          Icon(
            Icons.chevron_right_rounded,
            color: colors.iconPrimary,
          ),
        ],
      ),
    );
  }
}

class _DemoEntry {
  const _DemoEntry({
    required this.title,
    required this.subtitle,
    required this.builder,
  });

  final String title;
  final String subtitle;
  final WidgetBuilder builder;
}
