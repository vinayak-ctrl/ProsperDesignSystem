import 'package:flutter/material.dart';

import '../../../design_system/colors/ds_colors.dart';
import '../../../design_system/radius/ds_radius.dart';
import '../../../design_system/spacing/ds_spacing.dart';
import '../../../design_system/theme/ds_theme_extension.dart';
import '../../../design_system/tokens/ds_motion.dart';
import '../../../design_system/typography/ds_typography.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Data models
// ─────────────────────────────────────────────────────────────────────────────

class _CurveEntry {
  const _CurveEntry({
    required this.name,
    required this.curve,
    required this.duration,
    required this.colorGetter,
    required this.curveLabel,
  });

  final String name;
  final Curve curve;
  final Duration duration;
  final Color Function(DSColorPalette colors) colorGetter;
  final String curveLabel;
}

class _DurationEntry {
  const _DurationEntry({
    required this.name,
    required this.duration,
    required this.seriesIndex,
  });

  final String name;
  final Duration duration;

  /// 1st = lightest … 5th = darkest (maps to chartBlueSeries)
  final int seriesIndex;
}

// ─────────────────────────────────────────────────────────────────────────────
// Constants
// ─────────────────────────────────────────────────────────────────────────────

const _kTrackLabelWidth = 100.0;
const _kDotSize = 14.0;
const _kTrackHeight = 4.0;
const _kBarHeight = 28.0;

final _curves = <_CurveEntry>[
  _CurveEntry(
    name: 'standard',
    curve: DSMotion.curveStandard,
    duration: DSMotion.standard,
    colorGetter: (c) => c.chartBlueSeries2nd,
    curveLabel: 'easeInOut',
  ),
  _CurveEntry(
    name: 'enter',
    curve: DSMotion.curveEnter,
    duration: DSMotion.standard,
    colorGetter: (c) => c.chartGreenSeries2nd,
    curveLabel: 'easeOut',
  ),
  _CurveEntry(
    name: 'exit',
    curve: DSMotion.curveExit,
    duration: DSMotion.standard,
    colorGetter: (c) => c.chartYellowSeries2nd,
    curveLabel: 'easeIn',
  ),
  _CurveEntry(
    name: 'emphasized',
    curve: DSMotion.curveEmphasized,
    duration: DSMotion.comfortable,
    colorGetter: (c) => c.chartPurpleSeries2nd,
    curveLabel: 'Cubic(0.2,0,0,1)',
  ),
  _CurveEntry(
    name: 'spring',
    curve: DSMotion.curveSpring,
    duration: DSMotion.expressive,
    colorGetter: (c) => c.chartPinkSeries2nd,
    curveLabel: 'elasticOut',
  ),
  _CurveEntry(
    name: 'linear',
    curve: DSMotion.curveLinear,
    duration: DSMotion.standard,
    colorGetter: (c) => c.chartGraySeries2nd,
    curveLabel: 'linear',
  ),
];

final _durations = <_DurationEntry>[
  const _DurationEntry(name: 'instant', duration: DSMotion.instant, seriesIndex: 5),
  const _DurationEntry(name: 'quick', duration: DSMotion.quick, seriesIndex: 4),
  const _DurationEntry(name: 'standard', duration: DSMotion.standard, seriesIndex: 3),
  const _DurationEntry(name: 'comfortable', duration: DSMotion.comfortable, seriesIndex: 2),
  const _DurationEntry(name: 'expressive', duration: DSMotion.expressive, seriesIndex: 1),
];

// ─────────────────────────────────────────────────────────────────────────────
// Helpers
// ─────────────────────────────────────────────────────────────────────────────

String _ms(Duration d) => '${d.inMilliseconds}ms';

String _curveTokenName(String name) => 'DSMotion.curve${name[0].toUpperCase()}${name.substring(1)}';

String _durationTokenName(String name) => 'DSMotion.$name';

Curve _curveByName(String name) {
  switch (name) {
    case 'standard':
      return DSMotion.curveStandard;
    case 'enter':
      return DSMotion.curveEnter;
    case 'exit':
      return DSMotion.curveExit;
    case 'emphasized':
      return DSMotion.curveEmphasized;
    case 'spring':
      return DSMotion.curveSpring;
    case 'linear':
      return DSMotion.curveLinear;
    default:
      return DSMotion.curveStandard;
  }
}

Duration _durationByName(String name) {
  switch (name) {
    case 'instant':
      return DSMotion.instant;
    case 'quick':
      return DSMotion.quick;
    case 'standard':
      return DSMotion.standard;
    case 'comfortable':
      return DSMotion.comfortable;
    case 'expressive':
      return DSMotion.expressive;
    default:
      return DSMotion.standard;
  }
}

String _curveLabelByName(String name) {
  return _curves.firstWhere((e) => e.name == name, orElse: () => _curves.first).curveLabel;
}

Color _durationBarColor(DSColorPalette colors, int seriesIndex) {
  switch (seriesIndex) {
    case 1:
      return colors.chartBlueSeries1st;
    case 2:
      return colors.chartBlueSeries2nd;
    case 3:
      return colors.chartBlueSeries3rd;
    case 4:
      return colors.chartBlueSeries4th;
    case 5:
      return colors.chartBlueSeries5th;
    default:
      return colors.chartBlueSeries3rd;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Main Screen
// ─────────────────────────────────────────────────────────────────────────────

class CurveExplorerExample extends StatefulWidget {
  const CurveExplorerExample({super.key, this.showTokens = false});

  final bool showTokens;

  @override
  State<CurveExplorerExample> createState() => _CurveExplorerExampleState();
}

class _CurveExplorerExampleState extends State<CurveExplorerExample>
    with TickerProviderStateMixin {
  // ── Section 1: Curve Race controllers ──
  late final List<AnimationController> _curveControllers;
  late final List<Animation<double>> _curveAnimations;

  // ── Section 2: Duration Comparison controllers ──
  late final List<AnimationController> _durationControllers;
  late final List<Animation<double>> _durationAnimations;

  // ── Section 3: Pick & Preview ──
  String _selectedDuration = 'standard';
  String _selectedCurve = 'enter';
  late AnimationController _previewController;
  late Animation<double> _previewAnimation;

  @override
  void initState() {
    super.initState();
    _initCurveControllers();
    _initDurationControllers();
    _initPreviewController();
  }

  // ── Init helpers ──

  void _initCurveControllers() {
    _curveControllers = _curves.map((entry) {
      return AnimationController(
        duration: entry.duration,
        vsync: this,
      );
    }).toList();

    _curveAnimations = List.generate(_curves.length, (i) {
      return CurvedAnimation(
        parent: _curveControllers[i],
        curve: _curves[i].curve,
      );
    });
  }

  void _initDurationControllers() {
    _durationControllers = _durations.map((entry) {
      return AnimationController(
        duration: entry.duration,
        vsync: this,
      );
    }).toList();

    _durationAnimations = List.generate(_durations.length, (i) {
      return CurvedAnimation(
        parent: _durationControllers[i],
        curve: DSMotion.curveEnter,
      );
    });
  }

  void _initPreviewController() {
    _previewController = AnimationController(
      duration: _durationByName(_selectedDuration),
      vsync: this,
    );
    _previewAnimation = CurvedAnimation(
      parent: _previewController,
      curve: _curveByName(_selectedCurve),
    );
  }

  void _rebuildPreview() {
    _previewController.dispose();
    _previewController = AnimationController(
      duration: _durationByName(_selectedDuration),
      vsync: this,
    );
    _previewAnimation = CurvedAnimation(
      parent: _previewController,
      curve: _curveByName(_selectedCurve),
    );
    _previewController.forward(from: 0);
  }

  // ── Actions ──

  void _runAllCurves() {
    for (final c in _curveControllers) {
      c.forward(from: 0);
    }
  }

  void _replayCurve(int index) {
    _curveControllers[index].forward(from: 0);
  }

  void _runAllDurations() {
    for (final c in _durationControllers) {
      c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    for (final c in _curveControllers) {
      c.dispose();
    }
    for (final c in _durationControllers) {
      c.dispose();
    }
    _previewController.dispose();
    super.dispose();
  }

  // ── Build ──

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return Scaffold(
      backgroundColor: ds.colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: ds.colors.bgPrimary,
        foregroundColor: ds.colors.textPrimary,
        title: Text(
          'Curve Explorer',
          style: DSTypography.mobile.lineDefaultBold.copyWith(
            color: ds.colors.textPrimary,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: ds.colors.iconPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton.icon(
            onPressed: _runAllCurves,
            icon: Icon(Icons.play_arrow_rounded, size: DSSpacing.lg, color: ds.colors.textPrimary),
            label: Text(
              'Run All',
              style: DSTypography.mobile.lineSmallMedium.copyWith(
                color: ds.colors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: DSSpacing.xs),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: DSSpacing.md,
          vertical: DSSpacing.sm,
        ),
        children: [
          // ── Section 1: Curve Race Track ──
          _SectionHeader(title: 'Curve Race Track'),
          const SizedBox(height: DSSpacing.sm),
          ...List.generate(_curves.length, (i) {
            return _CurveTrackRow(
              entry: _curves[i],
              animation: _curveAnimations[i],
              onReplay: () => _replayCurve(i),
            );
          }),

          const SizedBox(height: DSSpacing.xl),

          // ── Section 2: Duration Comparison ──
          _SectionHeader(
            title: 'Duration Comparison',
            trailing: _SmallRunButton(onPressed: _runAllDurations),
          ),
          const SizedBox(height: DSSpacing.sm),
          ...List.generate(_durations.length, (i) {
            return _DurationBarRow(
              entry: _durations[i],
              animation: _durationAnimations[i],
            );
          }),

          const SizedBox(height: DSSpacing.xl),

          // ── Section 3: Pick & Preview ──
          _SectionHeader(title: 'Pick & Preview'),
          const SizedBox(height: DSSpacing.sm),
          _buildPickAndPreview(ds),

          const SizedBox(height: DSSpacing.xl2),
        ],
      ),
    );
  }

  // ── Section 3 builder ──

  Widget _buildPickAndPreview(DSThemeExtension ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Dropdowns
        Row(
          children: [
            Expanded(
              child: _TokenDropdown<String>(
                label: 'Duration',
                value: _selectedDuration,
                items: _durations.map((e) => e.name).toList(),
                displayBuilder: (v) => v,
                onChanged: (v) {
                  setState(() => _selectedDuration = v);
                  _rebuildPreview();
                },
              ),
            ),
            const SizedBox(width: DSSpacing.sm),
            Expanded(
              child: _TokenDropdown<String>(
                label: 'Curve',
                value: _selectedCurve,
                items: _curves.map((e) => e.name).toList(),
                displayBuilder: (v) => v,
                onChanged: (v) {
                  setState(() => _selectedCurve = v);
                  _rebuildPreview();
                },
              ),
            ),
          ],
        ),

        const SizedBox(height: DSSpacing.md),

        // Preview box
        AnimatedBuilder(
          animation: _previewAnimation,
          builder: (context, child) {
            return ClipRRect(
              borderRadius: DSRadius.xl.circular,
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ds.colors.bgSecondary,
                  borderRadius: DSRadius.xl.circular,
                  border: Border.all(color: ds.colors.borderPrimary),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: _previewAnimation.value *
                          (MediaQuery.of(context).size.width -
                              DSSpacing.md * 2 -
                              120),
                      top: DSSpacing.md,
                      child: Container(
                        width: 100,
                        height: 120 - DSSpacing.md * 2,
                        decoration: BoxDecoration(
                          color: ds.colors.bgActionPrimary,
                          borderRadius: DSRadius.xl.circular,
                          boxShadow: [
                            BoxShadow(
                              color: ds.colors.mainAlwaysBlack.withValues(alpha: 0.08),
                              blurRadius: DSSpacing.xs,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: ds.colors.textActionPrimary,
                          size: DSSpacing.xl,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        const SizedBox(height: DSSpacing.sm),

        // Combination label
        Center(
          child: Text(
            '${_durationTokenName(_selectedDuration)} + ${_curveTokenName(_selectedCurve)}',
            style: DSTypography.mobile.lineSmallMedium.copyWith(
              color: ds.colors.textSecondary,
            ),
          ),
        ),

        const SizedBox(height: DSSpacing.xs2),

        // Token detail label
        Center(
          child: Text(
            '${_curveTokenName(_selectedCurve)} · '
            '${_curveLabelByName(_selectedCurve)} · '
            '${_ms(_durationByName(_selectedDuration))}',
            style: DSTypography.mobile.disclaimerDefault.copyWith(
              color: ds.colors.textTertiary,
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Reusable sub-widgets
// ─────────────────────────────────────────────────────────────────────────────

/// Section header with optional trailing widget.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    return Row(
      children: [
        Text(
          title,
          style: DSTypography.mobile.lineDefaultBold.copyWith(
            color: ds.colors.textPrimary,
          ),
        ),
        const Spacer(),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// Small "Run ▶" button for sections.
class _SmallRunButton extends StatelessWidget {
  const _SmallRunButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: DSSpacing.sm,
          vertical: DSSpacing.xs2,
        ),
        decoration: BoxDecoration(
          color: ds.colors.bgActionPrimary,
          borderRadius: DSRadius.xl.circular,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Run',
              style: DSTypography.mobile.lineSmallMedium.copyWith(
                color: ds.colors.textActionPrimary,
              ),
            ),
            const SizedBox(width: DSSpacing.xs2),
            Icon(
              Icons.play_arrow_rounded,
              size: DSSpacing.md,
              color: ds.colors.textActionPrimary,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Section 1 — Curve Track Row
// ─────────────────────────────────────────────────────────────────────────────

class _CurveTrackRow extends StatelessWidget {
  const _CurveTrackRow({
    required this.entry,
    required this.animation,
    required this.onReplay,
  });

  final _CurveEntry entry;
  final Animation<double> animation;
  final VoidCallback onReplay;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    final dotColor = entry.colorGetter(ds.colors);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: DSSpacing.xs),
      child: Row(
        children: [
          // Curve name label
          SizedBox(
            width: _kTrackLabelWidth,
            child: Text(
              entry.name,
              style: DSTypography.mobile.lineSmallMedium.copyWith(
                color: ds.colors.textSecondary,
              ),
            ),
          ),

          // Track + dot
          Expanded(
            child: AnimatedBuilder(
              animation: animation,
              builder: (context, child) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final trackWidth = constraints.maxWidth;
                    final dotOffset =
                        animation.value * (trackWidth - _kDotSize);

                    return SizedBox(
                      height: DSSpacing.lg,
                      child: Stack(
                        alignment: Alignment.centerLeft,
                        children: [
                          // Track background
                          Container(
                            height: _kTrackHeight,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: ds.colors.bgTertiary,
                              borderRadius: DSRadius.full.circular,
                            ),
                          ),
                          // Moving dot
                          Positioned(
                            left: dotOffset,
                            child: Container(
                              width: _kDotSize,
                              height: _kDotSize,
                              decoration: BoxDecoration(
                                color: dotColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Duration label
          Padding(
            padding: const EdgeInsets.only(left: DSSpacing.xs),
            child: Text(
              _ms(entry.duration),
              style: DSTypography.mobile.disclaimerDefault.copyWith(
                color: ds.colors.textTertiary,
              ),
            ),
          ),

          // Replay button
          GestureDetector(
            onTap: onReplay,
            child: Padding(
              padding: const EdgeInsets.only(left: DSSpacing.xs2),
              child: Icon(
                Icons.play_arrow_rounded,
                size: DSSpacing.lg,
                color: ds.colors.textTertiary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Section 2 — Duration Bar Row
// ─────────────────────────────────────────────────────────────────────────────

class _DurationBarRow extends StatelessWidget {
  const _DurationBarRow({
    required this.entry,
    required this.animation,
  });

  final _DurationEntry entry;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    final barColor = _durationBarColor(ds.colors, entry.seriesIndex);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: DSSpacing.xs2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label row
          Row(
            children: [
              Text(
                entry.name,
                style: DSTypography.mobile.lineSmallMedium.copyWith(
                  color: ds.colors.textSecondary,
                ),
              ),
              const SizedBox(width: DSSpacing.xs),
              Text(
                _ms(entry.duration),
                style: DSTypography.mobile.disclaimerDefault.copyWith(
                  color: ds.colors.textTertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: DSSpacing.xs2),

          // Animated bar
          AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final barWidth = animation.value * constraints.maxWidth;
                  return Container(
                    height: _kBarHeight,
                    width: barWidth,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: DSRadius.xl.circular,
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Generic dropdown
// ─────────────────────────────────────────────────────────────────────────────

class _TokenDropdown<T> extends StatelessWidget {
  const _TokenDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.displayBuilder,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<T> items;
  final String Function(T) displayBuilder;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: DSTypography.mobile.disclaimerDefault.copyWith(
            color: ds.colors.textTertiary,
          ),
        ),
        const SizedBox(height: DSSpacing.xs2),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: DSSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: ds.colors.bgSecondary,
            borderRadius: DSRadius.xl.circular,
            border: Border.all(color: ds.colors.borderPrimary),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              isExpanded: true,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: ds.colors.iconPrimary,
                size: DSSpacing.lg,
              ),
              dropdownColor: ds.colors.bgSecondary,
              style: DSTypography.mobile.lineSmallMedium.copyWith(
                color: ds.colors.textPrimary,
              ),
              items: items.map((item) {
                return DropdownMenuItem<T>(
                  value: item,
                  child: Text(
                    displayBuilder(item),
                    style: DSTypography.mobile.lineSmallMedium.copyWith(
                      color: ds.colors.textPrimary,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (v) {
                if (v != null) onChanged(v);
              },
            ),
          ),
        ),
      ],
    );
  }
}
