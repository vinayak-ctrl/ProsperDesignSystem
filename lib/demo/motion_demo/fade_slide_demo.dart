import 'package:flutter/material.dart';
import 'package:prosper_design_system/design_system/design_system.dart';

/// Demonstrates all [DSMotion] curves side by side with replay buttons.
class FadeSlideDemo extends StatefulWidget {
  const FadeSlideDemo({super.key});

  @override
  State<FadeSlideDemo> createState() => _FadeSlideDemoState();
}

class _FadeSlideDemoState extends State<FadeSlideDemo> {
  Key _pageKey = UniqueKey();

  void _replayAll() {
    setState(() => _pageKey = UniqueKey());
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: colors.bgPrimary,
        title: Text(
          'Fade & Slide Curves',
          style: typography.headingSmall.copyWith(color: colors.textPrimary),
        ),
        iconTheme: IconThemeData(color: colors.iconPrimary),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: DS.space.sm),
            child: DSAnimatedPress(
              onTap: _replayAll,
              child: Container(
                padding: DSEdgeInsets.symmetric(
                  horizontal: DS.space.md,
                  vertical: DS.space.xs,
                ),
                decoration: BoxDecoration(
                  color: colors.bgActionPrimary,
                  borderRadius: DSBorderRadius.full,
                ),
                child: Text(
                  'Replay All',
                  style: typography.lineSmallBold.copyWith(
                    color: colors.textActionPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        key: _pageKey,
        padding: DSEdgeInsets.symmetric(
          horizontal: DS.space.lg,
          vertical: DS.space.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Each row shows a DSSlideFadeIn with a different curve. '
              'Tap "Replay All" to re-trigger all animations.',
              style: typography.paraDefaultRegular.copyWith(
                color: colors.textSecondary,
              ),
            ),
            SizedBox(height: DS.space.xl),
            const _CurveRow(
              label: 'Standard (easeInOut)',
              curve: DSMotion.curveStandard,
            ),
            const _CurveRow(
              label: 'Enter (easeOut)',
              curve: DSMotion.curveEnter,
              delay: Duration(milliseconds: 80),
            ),
            const _CurveRow(
              label: 'Exit (easeIn)',
              curve: DSMotion.curveExit,
              delay: Duration(milliseconds: 160),
            ),
            const _CurveRow(
              label: 'Emphasized (M3)',
              curve: DSMotion.curveEmphasized,
              delay: Duration(milliseconds: 240),
            ),
            const _CurveRow(
              label: 'Spring (elasticOut)',
              curve: DSMotion.curveSpring,
              delay: Duration(milliseconds: 320),
              duration: DSMotion.expressive,
            ),
            const _CurveRow(
              label: 'Linear',
              curve: DSMotion.curveLinear,
              delay: Duration(milliseconds: 400),
            ),
            SizedBox(height: DS.space.xl2),
            Text(
              'Direction Comparison',
              style: typography.headingSmall.copyWith(
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: DS.space.md),
            const _DirectionRow(
              label: 'From Up',
              direction: DSSlideDirection.up,
            ),
            const _DirectionRow(
              label: 'From Down',
              direction: DSSlideDirection.down,
              delay: Duration(milliseconds: 100),
            ),
            const _DirectionRow(
              label: 'From Left',
              direction: DSSlideDirection.left,
              delay: Duration(milliseconds: 200),
            ),
            const _DirectionRow(
              label: 'From Right',
              direction: DSSlideDirection.right,
              delay: Duration(milliseconds: 300),
            ),
            SizedBox(height: DS.space.xl4),
          ],
        ),
      ),
    );
  }
}

class _CurveRow extends StatelessWidget {
  const _CurveRow({
    required this.label,
    required this.curve,
    this.delay = Duration.zero,
    this.duration,
  });

  final String label;
  final Curve curve;
  final Duration delay;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Padding(
      padding: EdgeInsets.only(bottom: DS.space.sm),
      child: DSSlideFadeIn(
        curve: curve,
        delay: delay,
        duration: duration,
        child: Container(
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
                child: Text(
                  label,
                  style: typography.lineDefaultMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: DSEdgeInsets.symmetric(
                  horizontal: DS.space.xs,
                  vertical: DS.space.xs2,
                ),
                decoration: BoxDecoration(
                  color: colors.bgTertiary,
                  borderRadius: DSBorderRadius.full,
                ),
                child: Text(
                  '${DSMotion.standard.inMilliseconds}ms',
                  style: typography.disclaimerDefault.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DirectionRow extends StatelessWidget {
  const _DirectionRow({
    required this.label,
    required this.direction,
    this.delay = Duration.zero,
  });

  final String label;
  final DSSlideDirection direction;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Padding(
      padding: EdgeInsets.only(bottom: DS.space.sm),
      child: DSSlideFadeIn(
        fromDirection: direction,
        delay: delay,
        child: Container(
          width: double.infinity,
          padding: DSEdgeInsets.card,
          decoration: BoxDecoration(
            color: colors.bgSecondary,
            borderRadius: DSBorderRadius.xl,
            border: Border.all(color: colors.borderPrimary),
          ),
          child: Text(
            label,
            style: typography.lineDefaultMedium.copyWith(
              color: colors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
