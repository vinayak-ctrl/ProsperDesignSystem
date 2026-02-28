import 'package:flutter/material.dart';
import 'package:prosper_design_system/design_system/design_system.dart';

/// Demonstrates page transitions using [DSPageRoute].
///
/// Provides a toggle between standard and emphasized curves,
/// navigating to a second screen and back.
class PageTransitionDemo extends StatefulWidget {
  const PageTransitionDemo({super.key});

  @override
  State<PageTransitionDemo> createState() => _PageTransitionDemoState();
}

class _PageTransitionDemoState extends State<PageTransitionDemo> {
  bool _useEmphasized = false;

  void _navigateToSecond() {
    Navigator.of(context).push(
      DSPageRoute(
        enterCurve: _useEmphasized ? DSMotion.curveEmphasized : null,
        enterDuration:
            _useEmphasized ? DSMotion.comfortable : null,
        builder: (_) => _SecondScreen(useEmphasized: _useEmphasized),
      ),
    );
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
          'Page Transitions',
          style: typography.headingSmall.copyWith(color: colors.textPrimary),
        ),
        iconTheme: IconThemeData(color: colors.iconPrimary),
      ),
      body: Padding(
        padding: DSEdgeInsets.symmetric(
          horizontal: DS.space.lg,
          vertical: DS.space.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Screen A',
              style: typography.headingDefault.copyWith(
                color: colors.textPrimary,
              ),
            ),
            SizedBox(height: DS.space.xs),
            Text(
              'Tap the button to navigate to Screen B using DSPageRoute. '
              'Toggle between standard and emphasized curves.',
              style: typography.paraDefaultRegular.copyWith(
                color: colors.textSecondary,
              ),
            ),
            SizedBox(height: DS.space.xl),
            Row(
              children: [
                Text(
                  'Emphasized curve',
                  style: typography.lineDefaultMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                const Spacer(),
                Switch(
                  value: _useEmphasized,
                  onChanged: (v) => setState(() => _useEmphasized = v),
                ),
              ],
            ),
            SizedBox(height: DS.space.xs),
            Text(
              _useEmphasized
                  ? 'Using DSMotion.curveEmphasized + comfortable (400ms)'
                  : 'Using DSMotion.curveEnter + standard (300ms)',
              style: typography.lineSmallRegular.copyWith(
                color: colors.textTertiary,
              ),
            ),
            SizedBox(height: DS.space.xl2),
            Center(
              child: DSAnimatedPress(
                onTap: _navigateToSecond,
                child: Container(
                  padding: DSEdgeInsets.symmetric(
                    horizontal: DS.space.xl2,
                    vertical: DS.space.md,
                  ),
                  decoration: BoxDecoration(
                    color: colors.bgActionPrimary,
                    borderRadius: DSBorderRadius.xl,
                  ),
                  child: Text(
                    'Go to Screen B →',
                    style: typography.lineDefaultBold.copyWith(
                      color: colors.textActionPrimary,
                    ),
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

class _SecondScreen extends StatelessWidget {
  const _SecondScreen({required this.useEmphasized});

  final bool useEmphasized;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Scaffold(
      backgroundColor: colors.bgSecondary,
      appBar: AppBar(
        backgroundColor: colors.bgSecondary,
        title: Text(
          'Screen B',
          style: typography.headingSmall.copyWith(color: colors.textPrimary),
        ),
        iconTheme: IconThemeData(color: colors.iconPrimary),
      ),
      body: Center(
        child: DSFadeIn(
          child: Padding(
            padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle_outline_rounded,
                  size: 64,
                  color: colors.signalIconPositivePrimary,
                ),
                SizedBox(height: DS.space.lg),
                Text(
                  'You arrived here!',
                  style: typography.headingDefault.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                SizedBox(height: DS.space.xs),
                Text(
                  useEmphasized
                      ? 'Emphasized curve (Cubic 0.2, 0, 0, 1.0)'
                      : 'Standard enter curve (easeOut)',
                  style: typography.lineDefaultRegular.copyWith(
                    color: colors.textTertiary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: DS.space.xl2),
                DSAnimatedPress(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    padding: DSEdgeInsets.symmetric(
                      horizontal: DS.space.xl2,
                      vertical: DS.space.md,
                    ),
                    decoration: BoxDecoration(
                      color: colors.bgActionPrimary,
                      borderRadius: DSBorderRadius.xl,
                    ),
                    child: Text(
                      '← Go Back',
                      style: typography.lineDefaultBold.copyWith(
                        color: colors.textActionPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
