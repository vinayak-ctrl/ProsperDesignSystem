import 'package:flutter/material.dart';
import 'package:prosper_design_system/design_system/design_system.dart';

/// Demonstrates [DSAnimatedPress] with different scale values and durations.
///
/// Shows a grid of interactive cards/buttons.
class MicroInteractionDemo extends StatelessWidget {
  const MicroInteractionDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    final configs = <_PressConfig>[
      const _PressConfig(label: 'Default\n0.97', scaleDown: 0.97),
      const _PressConfig(label: 'Subtle\n0.99', scaleDown: 0.99),
      const _PressConfig(label: 'Strong\n0.93', scaleDown: 0.93),
      const _PressConfig(label: 'Bouncy\n0.95', scaleDown: 0.95, duration: Duration(milliseconds: 250)),
      const _PressConfig(label: 'Instant\n0.97', scaleDown: 0.97, duration: Duration(milliseconds: 80)),
      const _PressConfig(label: 'Slow\n0.95', scaleDown: 0.95, duration: Duration(milliseconds: 400)),
    ];

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: colors.bgPrimary,
        title: Text(
          'Micro Interactions',
          style: typography.headingSmall.copyWith(color: colors.textPrimary),
        ),
        iconTheme: IconThemeData(color: colors.iconPrimary),
      ),
      body: SingleChildScrollView(
        padding: DSEdgeInsets.symmetric(
          horizontal: DS.space.lg,
          vertical: DS.space.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tap & hold each card to feel the press animation.',
              style: typography.paraDefaultRegular.copyWith(
                color: colors.textSecondary,
              ),
            ),
            SizedBox(height: DS.space.xl),
            DSStaggeredList(
              children: [
                // Grid layout: 2 columns
                for (int i = 0; i < configs.length; i += 2)
                  Padding(
                    padding: EdgeInsets.only(bottom: DS.space.sm),
                    child: Row(
                      children: [
                        Expanded(
                          child: _PressCard(config: configs[i]),
                        ),
                        SizedBox(width: DS.space.sm),
                        Expanded(
                          child: i + 1 < configs.length
                              ? _PressCard(config: configs[i + 1])
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            SizedBox(height: DS.space.xl2),
            Text(
              'Full-width button',
              style: typography.lineDefaultBold.copyWith(
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: DS.space.sm),
            DSAnimatedPress(
              onTap: () {},
              child: Container(
                width: double.infinity,
                padding: DSEdgeInsets.symmetric(
                  horizontal: DS.space.xl,
                  vertical: DS.space.md,
                ),
                decoration: BoxDecoration(
                  color: colors.bgActionPrimary,
                  borderRadius: DSBorderRadius.xl,
                ),
                child: Text(
                  'Press me',
                  textAlign: TextAlign.center,
                  style: typography.lineDefaultBold.copyWith(
                    color: colors.textActionPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PressCard extends StatelessWidget {
  const _PressCard({required this.config});

  final _PressConfig config;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return DSAnimatedPress(
      scaleDown: config.scaleDown,
      duration: config.duration,
      onTap: () {},
      child: Container(
        height: 120,
        padding: DSEdgeInsets.card,
        decoration: BoxDecoration(
          color: colors.bgSecondary,
          borderRadius: DSBorderRadius.xl,
          border: Border.all(color: colors.borderPrimary),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.touch_app_outlined,
              color: colors.iconPrimary,
              size: 28,
            ),
            SizedBox(height: DS.space.xs),
            Text(
              config.label,
              textAlign: TextAlign.center,
              style: typography.lineSmallMedium.copyWith(
                color: colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PressConfig {
  const _PressConfig({
    required this.label,
    required this.scaleDown,
    this.duration,
  });

  final String label;
  final double scaleDown;
  final Duration? duration;
}
