import 'dart:async';

import 'package:flutter/material.dart';

import '../../design_system/motion/ds_animated_press.dart';
import '../../design_system/motion/ds_page_route.dart';
import '../../design_system/motion/ds_slide_fade_in.dart';
import '../../design_system/motion/ds_staggered_list.dart';
import '../../design_system/radius/ds_radius.dart';
import '../../design_system/shadows/ds_shadows.dart';
import '../../design_system/spacing/ds_spacing.dart';
import '../../design_system/theme/ds_theme_extension.dart';
import '../../design_system/tokens/ds_motion.dart';
import '../../design_system/typography/ds_typography.dart';
import 'examples/curve_explorer_example.dart';
import 'examples/fade_slide_example.dart';
import 'examples/micro_interaction_example.dart';
import 'examples/page_transition_example.dart';
import 'examples/staggered_list_example.dart';

/// Interactive playground for exploring all Motion Design System demos.
///
/// Provides global controls (speed, replay, token labels) and sections
/// for page transitions, fade/slide, staggered lists, micro-interactions,
/// duration comparison, and curve comparison.
///
/// Organised in two tabs:
///   Tab 1 — "Tokens": all existing controls & comparisons.
///   Tab 2 — "UI Examples": category cards linking to real-world demos.
class MotionPlayground extends StatefulWidget {
  const MotionPlayground({super.key});

  @override
  State<MotionPlayground> createState() => _MotionPlaygroundState();
}

class _MotionPlaygroundState extends State<MotionPlayground>
    with TickerProviderStateMixin {
  bool _isDark = true;
  double _speedFactor = 1;
  bool _showTokens = false;

  // Replay key — incrementing forces all keyed children to rebuild.
  int _replayCounter = 0;

  // Staggered-list controls
  double _staggerDelayMs = 60;
  int _staggerItemCount = 6;

  // Custom page-transition controls
  double _customDurationMs = 300;
  int _customCurveIndex = 0;

  // Duration-comparison run key
  int _durationRunKey = 0;

  // Curve-comparison run key
  int _curveRunKey = 0;

  // Tab controller
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Scales a [Duration] by the current speed factor.
  Duration _scaled(Duration d) =>
      Duration(milliseconds: (d.inMilliseconds / _speedFactor).round());

  void _replayAll() {
    setState(() {
      _replayCounter++;
      _durationRunKey++;
      _curveRunKey++;
    });
  }

  // ===== CURVE HELPERS =====

  static const List<_CurveEntry> _curves = [
    _CurveEntry('standard', DSMotion.curveStandard, 'curveStandard'),
    _CurveEntry('enter', DSMotion.curveEnter, 'curveEnter'),
    _CurveEntry('exit', DSMotion.curveExit, 'curveExit'),
    _CurveEntry('emphasized', DSMotion.curveEmphasized, 'curveEmphasized'),
    _CurveEntry('spring', DSMotion.curveSpring, 'curveSpring'),
    _CurveEntry('linear', DSMotion.curveLinear, 'curveLinear'),
  ];

  @override
  Widget build(BuildContext context) {
    final themeData = _isDark
        ? ThemeData.dark(useMaterial3: true).copyWith(
            extensions: [DSThemeExtension.dark],
          )
        : ThemeData.light(useMaterial3: true).copyWith(
            extensions: [DSThemeExtension.light],
          );

    return Theme(
      data: themeData,
      child: Builder(
        builder: (context) {
          final ds = context.ds;
          return Scaffold(
            backgroundColor: ds.colors.bgPrimary,
            appBar: _buildAppBar(ds),
            body: Column(
              children: [
                _ControlsBar(
                  ds: ds,
                  speedFactor: _speedFactor,
                  showTokens: _showTokens,
                  onReplayAll: _replayAll,
                  onSpeedChanged: (v) => setState(() => _speedFactor = v),
                  onShowTokensChanged: (v) =>
                      setState(() => _showTokens = v),
                ),
                // ─── Tab bar ───
                ColoredBox(
                  color: ds.colors.bgPrimary,
                  child: TabBar(
                    controller: _tabController,
                    labelColor: ds.colors.textPrimary,
                    unselectedLabelColor: ds.colors.textTertiary,
                    indicatorColor: ds.colors.bgActionPrimary,
                    indicatorSize: TabBarIndicatorSize.label,
                    labelStyle: DSTypography.mobile.lineSmallBold,
                    unselectedLabelStyle:
                        DSTypography.mobile.lineSmallRegular,
                    tabs: const [
                      Tab(text: 'Tokens'),
                      Tab(text: 'UI Examples'),
                    ],
                  ),
                ),
                // ─── Tab body ───
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // TAB 1 — Tokens (existing content)
                      _buildTokensTab(ds),
                      // TAB 2 — UI Examples
                      _UIExamplesTab(
                        ds: ds,
                        showTokens: _showTokens,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ─────────────────────────── TAB 1 — TOKENS ───────────────────────────

  Widget _buildTokensTab(DSThemeExtension ds) => ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: DSSpacing.md,
          vertical: DSSpacing.sm,
        ),
        children: [
          // 1. PAGE TRANSITIONS
          _SectionHeader(
            title: 'Page Transitions',
            ds: ds,
          ),
          const SizedBox(height: DSSpacing.sm),
          _buildPageTransitions(ds),

          const SizedBox(height: DSSpacing.xl),

          // 2. FADE & SLIDE
          _SectionHeader(
            title: 'Fade & Slide',
            ds: ds,
          ),
          const SizedBox(height: DSSpacing.sm),
          _buildFadeSlideGrid(ds),

          const SizedBox(height: DSSpacing.xl),

          // 3. STAGGERED LIST
          _SectionHeader(
            title: 'Staggered List',
            ds: ds,
          ),
          const SizedBox(height: DSSpacing.sm),
          _buildStaggeredList(ds),

          const SizedBox(height: DSSpacing.xl),

          // 4. MICRO INTERACTIONS (PRESS)
          _SectionHeader(
            title: 'Micro Interactions (Press)',
            ds: ds,
          ),
          const SizedBox(height: DSSpacing.sm),
          _buildMicroInteractions(ds),

          const SizedBox(height: DSSpacing.xl),

          // 5. DURATION COMPARISON
          _SectionHeader(
            title: 'Duration Comparison',
            ds: ds,
          ),
          const SizedBox(height: DSSpacing.sm),
          _buildDurationComparison(ds),

          const SizedBox(height: DSSpacing.xl),

          // 6. CURVE COMPARISON
          _SectionHeader(
            title: 'Curve Comparison',
            ds: ds,
          ),
          const SizedBox(height: DSSpacing.sm),
          _buildCurveComparison(ds),

          const SizedBox(height: DSSpacing.xl4),
        ],
      );

  // ─────────────────────────── APP BAR ───────────────────────────

  AppBar _buildAppBar(DSThemeExtension ds) => AppBar(
        backgroundColor: ds.colors.bgPrimary,
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Motion Playground',
              style: DSTypography.mobile.lineDefaultBold.copyWith(
                color: ds.colors.textPrimary,
              ),
            ),
            Text(
              'Prosper Design System',
              style: DSTypography.mobile.disclaimerDefault.copyWith(
                color: ds.colors.textTertiary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              color: ds.colors.iconPrimary,
            ),
            onPressed: () => setState(() => _isDark = !_isDark),
            tooltip: 'Toggle theme',
          ),
          const SizedBox(width: DSSpacing.xs),
        ],
      );

  // ─────────────────── SECTION 1: PAGE TRANSITIONS ───────────────────

  Widget _buildPageTransitions(DSThemeExtension ds) => _DemoCard(
        ds: ds,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_showTokens)
              _TokenLabel(
                'DSMotion.pageEnterDuration (${DSMotion.pageEnterDuration.inMilliseconds}ms) · '
                'DSMotion.pageEnterCurve',
                ds: ds,
              ),
            const SizedBox(height: DSSpacing.sm),
            Wrap(
              spacing: DSSpacing.xs,
              runSpacing: DSSpacing.xs,
              children: [
                _PillButton(
                  label: 'Standard →',
                  ds: ds,
                  onTap: () => _pushTransitionDemo(
                    context,
                    'Standard Transition',
                    ds,
                  ),
                ),
                _PillButton(
                  label: 'Emphasized →',
                  ds: ds,
                  onTap: () => _pushTransitionDemo(
                    context,
                    'Emphasized Transition',
                    ds,
                    enterCurve: DSMotion.curveEmphasized,
                    enterDuration: DSMotion.modalEnterDuration,
                  ),
                ),
              ],
            ),
            const SizedBox(height: DSSpacing.md),
            Text(
              'Custom',
              style: DSTypography.mobile.lineSmallBold.copyWith(
                color: ds.colors.textPrimary,
              ),
            ),
            const SizedBox(height: DSSpacing.xs),
            Row(
              children: [
                Text(
                  '${_customDurationMs.round()}ms',
                  style: DSTypography.mobile.disclaimerDefault.copyWith(
                    color: ds.colors.textTertiary,
                  ),
                ),
                Expanded(
                  child: Slider(
                    value: _customDurationMs,
                    min: 80,
                    max: 600,
                    divisions: 26,
                    onChanged: (v) =>
                        setState(() => _customDurationMs = v),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  'Curve:',
                  style: DSTypography.mobile.disclaimerDefault.copyWith(
                    color: ds.colors.textTertiary,
                  ),
                ),
                const SizedBox(width: DSSpacing.xs),
                Expanded(
                  child: DropdownButton<int>(
                    value: _customCurveIndex,
                    isExpanded: true,
                    dropdownColor: ds.colors.bgSecondary,
                    style: DSTypography.mobile.lineSmallRegular.copyWith(
                      color: ds.colors.textPrimary,
                    ),
                    items: [
                      for (int i = 0; i < _curves.length; i++)
                        DropdownMenuItem(
                          value: i,
                          child: Text(_curves[i].label),
                        ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _customCurveIndex = v);
                    },
                  ),
                ),
                const SizedBox(width: DSSpacing.xs),
                _PillButton(
                  label: 'Go →',
                  ds: ds,
                  onTap: () => _pushTransitionDemo(
                    context,
                    'Custom (${_customDurationMs.round()}ms, ${_curves[_customCurveIndex].label})',
                    ds,
                    enterDuration: Duration(
                      milliseconds: _customDurationMs.round(),
                    ),
                    enterCurve: _curves[_customCurveIndex].curve,
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  void _pushTransitionDemo(
    BuildContext context,
    String title,
    DSThemeExtension ds, {
    Duration? enterDuration,
    Curve? enterCurve,
  }) {
    Navigator.of(context).push(
      DSPageRoute(
        enterDuration:
            enterDuration != null ? _scaled(enterDuration) : null,
        enterCurve: enterCurve,
        builder: (context) => _TransitionDestination(
          title: title,
          ds: ds,
        ),
      ),
    );
  }

  // ─────────────────── SECTION 2: FADE & SLIDE ───────────────────

  Widget _buildFadeSlideGrid(DSThemeExtension ds) {
    const directions = DSSlideDirection.values;
    final demoColors = [
      ds.colors.chartBlueSeries3rd,
      ds.colors.chartGreenSeries3rd,
      ds.colors.chartPurpleSeries3rd,
      ds.colors.chartYellowSeries3rd,
    ];

    return GridView.builder(
      key: ValueKey('fade-slide-$_replayCounter'),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: DSSpacing.xs,
        crossAxisSpacing: DSSpacing.xs,
        childAspectRatio: 1.4,
      ),
      itemCount: directions.length,
      itemBuilder: (context, index) {
        final dir = directions[index];
        return GestureDetector(
          onTap: () => setState(() => _replayCounter++),
          child: _DemoCard(
            ds: ds,
            padding: DSSpacing.sm,
            child: DSSlideFadeIn(
              key: ValueKey('sf-$dir-$_replayCounter'),
              fromDirection: dir,
              duration: _scaled(DSMotion.fadeInDuration),
              delay: Duration(milliseconds: index * 80),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: demoColors[index % demoColors.length],
                      borderRadius: DSBorderRadius.xl,
                    ),
                    child: Icon(
                      _directionIcon(dir),
                      color: ds.colors.mainAlwaysWhite,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: DSSpacing.xs),
                  Text(
                    dir.name,
                    style:
                        DSTypography.mobile.lineSmallMedium.copyWith(
                      color: ds.colors.textPrimary,
                    ),
                  ),
                  if (_showTokens)
                    _TokenLabel(
                      'DSSlideDirection.${dir.name}',
                      ds: ds,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  IconData _directionIcon(DSSlideDirection dir) {
    switch (dir) {
      case DSSlideDirection.up:
        return Icons.arrow_upward_rounded;
      case DSSlideDirection.down:
        return Icons.arrow_downward_rounded;
      case DSSlideDirection.left:
        return Icons.arrow_back_rounded;
      case DSSlideDirection.right:
        return Icons.arrow_forward_rounded;
    }
  }

  // ─────────────────── SECTION 3: STAGGERED LIST ───────────────────

  Widget _buildStaggeredList(DSThemeExtension ds) {
    final staggerKey =
        ValueKey('stagger-$_replayCounter-$_staggerDelayMs-$_staggerItemCount');

    return _DemoCard(
      ds: ds,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Delay: ${_staggerDelayMs.round()}ms',
                style: DSTypography.mobile.disclaimerDefault.copyWith(
                  color: ds.colors.textTertiary,
                ),
              ),
              Expanded(
                child: Slider(
                  value: _staggerDelayMs,
                  min: 40,
                  max: 120,
                  divisions: 8,
                  onChanged: (v) =>
                      setState(() => _staggerDelayMs = v),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                'Items:',
                style: DSTypography.mobile.disclaimerDefault.copyWith(
                  color: ds.colors.textTertiary,
                ),
              ),
              const SizedBox(width: DSSpacing.xs),
              for (final count in [3, 6, 9])
                Padding(
                  padding: const EdgeInsets.only(right: DSSpacing.xs),
                  child: ChoiceChip(
                    label: Text('$count'),
                    selected: _staggerItemCount == count,
                    onSelected: (_) =>
                        setState(() => _staggerItemCount = count),
                    labelStyle:
                        DSTypography.mobile.disclaimerDefault.copyWith(
                      color: _staggerItemCount == count
                          ? ds.colors.textActionPrimary
                          : ds.colors.textPrimary,
                    ),
                    selectedColor: ds.colors.bgActionPrimary,
                    backgroundColor: ds.colors.bgTertiary,
                    side: BorderSide.none,
                  ),
                ),
              const Spacer(),
              _PillButton(
                label: 'Replay',
                ds: ds,
                onTap: () => setState(() => _replayCounter++),
              ),
            ],
          ),
          const SizedBox(height: DSSpacing.sm),
          if (_showTokens)
            _TokenLabel(
              'DSMotion.staggerDelay (${_staggerDelayMs.round()}ms) · '
              'DSMotion.fadeInDuration',
              ds: ds,
            ),
          const SizedBox(height: DSSpacing.xs),
          DSStaggeredList(
            key: staggerKey,
            staggerDelay: Duration(milliseconds: _staggerDelayMs.round()),
            duration: _scaled(DSMotion.fadeInDuration),
            children: List.generate(_staggerItemCount, (i) =>
              Padding(
                padding: const EdgeInsets.only(bottom: DSSpacing.xs),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DSSpacing.md,
                    vertical: DSSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: ds.colors.bgTertiary,
                    borderRadius: DSBorderRadius.xl,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: ds.colors.chartBlueSeries3rd
                              .withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${i + 1}',
                            style: DSTypography.mobile.lineSmallBold
                                .copyWith(
                              color: ds.colors.chartBlueSeries3rd,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: DSSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'List Item ${i + 1}',
                              style: DSTypography
                                  .mobile.lineSmallMedium
                                  .copyWith(
                                color: ds.colors.textPrimary,
                              ),
                            ),
                            Text(
                              'Stagger delay: ${(_staggerDelayMs * i).round()}ms',
                              style: DSTypography
                                  .mobile.disclaimerDefault
                                  .copyWith(
                                color: ds.colors.textTertiary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────── SECTION 4: MICRO INTERACTIONS ────────────────

  Widget _buildMicroInteractions(DSThemeExtension ds) {
    const scales = [0.99, 0.97, 0.95, 0.92, 0.88, 0.80];
    final colors = [
      ds.colors.chartPurpleSeries3rd,
      ds.colors.chartBlueSeries3rd,
      ds.colors.chartGreenSeries3rd,
      ds.colors.chartYellowSeries3rd,
      ds.colors.chartRedSeries3rd,
      ds.colors.chartPinkSeries3rd,
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: DSSpacing.xs,
        crossAxisSpacing: DSSpacing.xs,
      ),
      itemCount: scales.length,
      itemBuilder: (context, index) {
        final scale = scales[index];
        return DSAnimatedPress(
          scaleDown: scale,
          duration: _scaled(DSMotion.buttonFeedbackDuration),
          onTap: () {},
          child: _DemoCard(
            ds: ds,
            padding: DSSpacing.sm,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: colors[index],
                    borderRadius: DSBorderRadius.xl,
                  ),
                  child: Icon(
                    Icons.touch_app_rounded,
                    color: ds.colors.mainAlwaysWhite,
                    size: 20,
                  ),
                ),
                const SizedBox(height: DSSpacing.xs),
                Text(
                  '$scale',
                  style: DSTypography.mobile.lineSmallBold.copyWith(
                    color: ds.colors.textPrimary,
                  ),
                ),
                if (_showTokens)
                  _TokenLabel(
                    'scaleDown: $scale',
                    ds: ds,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ──────────────── SECTION 5: DURATION COMPARISON ────────────────

  Widget _buildDurationComparison(DSThemeExtension ds) {
    const durations = <_DurationEntry>[
      _DurationEntry('instant', DSMotion.instant),
      _DurationEntry('quick', DSMotion.quick),
      _DurationEntry('standard', DSMotion.standard),
      _DurationEntry('comfortable', DSMotion.comfortable),
      _DurationEntry('expressive', DSMotion.expressive),
    ];

    return _DemoCard(
      ds: ds,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (_showTokens)
                Expanded(
                  child: _TokenLabel(
                    'DSMotion.instant → expressive',
                    ds: ds,
                  ),
                ),
              _PillButton(
                label: 'Run',
                ds: ds,
                onTap: () => setState(() => _durationRunKey++),
              ),
            ],
          ),
          const SizedBox(height: DSSpacing.sm),
          for (final entry in durations)
            Padding(
              padding: const EdgeInsets.only(bottom: DSSpacing.xs),
              child: _DurationBar(
                key: ValueKey('dur-${entry.label}-$_durationRunKey'),
                label: entry.label,
                duration: _scaled(entry.duration),
                color: ds.colors.chartBlueSeries3rd,
                ds: ds,
              ),
            ),
        ],
      ),
    );
  }

  // ──────────────── SECTION 6: CURVE COMPARISON ────────────────

  Widget _buildCurveComparison(DSThemeExtension ds) => _DemoCard(
        ds: ds,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (_showTokens)
                  Expanded(
                    child: _TokenLabel(
                      'All curves · DSMotion.standard (${DSMotion.standard.inMilliseconds}ms)',
                      ds: ds,
                    ),
                  ),
                _PillButton(
                  label: 'Run All',
                  ds: ds,
                  onTap: () => setState(() => _curveRunKey++),
                ),
              ],
            ),
            const SizedBox(height: DSSpacing.sm),
            for (final entry in _curves)
              Padding(
                padding: const EdgeInsets.only(bottom: DSSpacing.xs),
                child: _CurveDotRow(
                  key: ValueKey('curve-${entry.label}-$_curveRunKey'),
                  label: entry.label,
                  curve: entry.curve,
                  duration: _scaled(DSMotion.standard),
                  color: ds.colors.chartPurpleSeries3rd,
                  ds: ds,
                  showToken: _showTokens,
                  tokenName: entry.tokenName,
                ),
              ),
          ],
        ),
      );
}

// ═══════════════════════════════════════════════════════════════════
//  TAB 2 — UI EXAMPLES
// ═══════════════════════════════════════════════════════════════════

class _UIExamplesTab extends StatelessWidget {
  const _UIExamplesTab({
    required this.ds,
    required this.showTokens,
  });

  final DSThemeExtension ds;
  final bool showTokens;

  static const _categories = <_CategoryData>[
    _CategoryData(
      name: 'Page Transitions',
      description: 'Navigate between screens',
      icon: Icons.swap_horiz_rounded,
      color: _CategoryColor.blue,
    ),
    _CategoryData(
      name: 'Fade & Slide',
      description: 'Elements entering and leaving',
      icon: Icons.animation_rounded,
      color: _CategoryColor.green,
    ),
    _CategoryData(
      name: 'Staggered List',
      description: 'Sequential entrance of items',
      icon: Icons.view_list_rounded,
      color: _CategoryColor.purple,
    ),
    _CategoryData(
      name: 'Micro Interactions',
      description: 'Press and feedback animations',
      icon: Icons.touch_app_rounded,
      color: _CategoryColor.pink,
    ),
    _CategoryData(
      name: 'Curve Explorer',
      description: 'Compare all motion curves',
      icon: Icons.show_chart_rounded,
      color: _CategoryColor.yellow,
    ),
  ];

  @override
  Widget build(BuildContext context) => ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: DSSpacing.md,
        vertical: DSSpacing.md,
      ),
      children: [
        DSStaggeredList(
          children: [
            for (int i = 0; i < _categories.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: DSSpacing.sm),
                child: _CategoryCard(
                  data: _categories[i],
                  ds: ds,
                  showTokens: showTokens,
                  onTap: () => _openExample(context, i),
                ),
              ),
          ],
        ),
      ],
    );

  void _openExample(BuildContext context, int index) {
    final Widget screen;
    switch (index) {
      case 0:
        screen = PageTransitionExample(showTokens: showTokens);
      case 1:
        screen = FadeSlideExample(showTokens: showTokens);
      case 2:
        screen = StaggeredListExample(showTokens: showTokens);
      case 3:
        screen = MicroInteractionExample(showTokens: showTokens);
      case 4:
        screen = CurveExplorerExample(showTokens: showTokens);
      default:
        return;
    }
    Navigator.of(context).push(
      DSPageRoute(builder: (_) => screen),
    );
  }
}

/// Data model for a UI example category.
class _CategoryData {
  const _CategoryData({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String name;
  final String description;
  final IconData icon;
  final _CategoryColor color;
}

enum _CategoryColor { blue, green, purple, pink, yellow }

/// A single category card in the UI Examples tab.
class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.data,
    required this.ds,
    required this.showTokens,
    required this.onTap,
  });

  final _CategoryData data;
  final DSThemeExtension ds;
  final bool showTokens;
  final VoidCallback onTap;

  Color _accentColor() {
    switch (data.color) {
      case _CategoryColor.blue:
        return ds.colors.chartBlueSeries3rd;
      case _CategoryColor.green:
        return ds.colors.chartGreenSeries3rd;
      case _CategoryColor.purple:
        return ds.colors.chartPurpleSeries3rd;
      case _CategoryColor.pink:
        return ds.colors.chartPinkSeries3rd;
      case _CategoryColor.yellow:
        return ds.colors.chartYellowSeries3rd;
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = _accentColor();

    return DSAnimatedPress(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(DSSpacing.md),
        decoration: BoxDecoration(
          color: ds.colors.bgSecondary,
          borderRadius: DSBorderRadius.xl,
          boxShadow:
              ds.isDark ? DSShadows.dark.shadow200 : DSShadows.light.shadow200,
        ),
        child: Row(
          children: [
            // Animated preview thumbnail
            _AnimatedPreviewThumbnail(
              icon: data.icon,
              accent: accent,
              ds: ds,
            ),
            const SizedBox(width: DSSpacing.md),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.name,
                    style: DSTypography.mobile.lineDefaultBold.copyWith(
                      color: ds.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: DSSpacing.xs2),
                  Text(
                    data.description,
                    style: DSTypography.mobile.lineSmallRegular.copyWith(
                      color: ds.colors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: DSSpacing.xs),
            // "Explore →" pill
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: DSSpacing.sm,
                vertical: DSSpacing.xs2,
              ),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.15),
                borderRadius: DSBorderRadius.full,
              ),
              child: Text(
                'Explore →',
                style: DSTypography.mobile.disclaimerDefault.copyWith(
                  color: accent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small looping animated thumbnail for category cards.
class _AnimatedPreviewThumbnail extends StatefulWidget {
  const _AnimatedPreviewThumbnail({
    required this.icon,
    required this.accent,
    required this.ds,
  });

  final IconData icon;
  final Color accent;
  final DSThemeExtension ds;

  @override
  State<_AnimatedPreviewThumbnail> createState() =>
      _AnimatedPreviewThumbnailState();
}

class _AnimatedPreviewThumbnailState extends State<_AnimatedPreviewThumbnail>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: DSMotion.expressive,
      vsync: this,
    )..repeat(reverse: true);

    _scale = Tween<double>(begin: 0.92, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: DSMotion.curveStandard,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(
        scale: _scale,
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: widget.accent.withValues(alpha: 0.15),
            borderRadius: DSBorderRadius.xl,
          ),
          child: Icon(
            widget.icon,
            color: widget.accent,
            size: 24,
          ),
        ),
      );
}

// ═══════════════════════════════════════════════════════════════════
//  PRIVATE HELPER WIDGETS
// ═══════════════════════════════════════════════════════════════════

/// Sticky controls bar below the app bar.
class _ControlsBar extends StatelessWidget {
  const _ControlsBar({
    required this.ds,
    required this.speedFactor,
    required this.showTokens,
    required this.onReplayAll,
    required this.onSpeedChanged,
    required this.onShowTokensChanged,
  });

  final DSThemeExtension ds;
  final double speedFactor;
  final bool showTokens;
  final VoidCallback onReplayAll;
  final ValueChanged<double> onSpeedChanged;
  final ValueChanged<bool> onShowTokensChanged;

  @override
  Widget build(BuildContext context) => Container(
        color: ds.colors.bgPrimary,
        padding: const EdgeInsets.symmetric(
          horizontal: DSSpacing.md,
          vertical: DSSpacing.xs2,
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _PillButton(
                label: 'Replay All',
                ds: ds,
                onTap: onReplayAll,
              ),
              const SizedBox(width: DSSpacing.sm),
              // Speed selector
              for (final entry in <MapEntry<String, double>>[
                const MapEntry('0.5×', 0.5),
                const MapEntry('1×', 1),
                const MapEntry('2×', 2),
              ])
                Padding(
                  padding: const EdgeInsets.only(right: DSSpacing.xs2),
                  child: ChoiceChip(
                    label: Text(entry.key),
                    selected: speedFactor == entry.value,
                    onSelected: (_) => onSpeedChanged(entry.value),
                    labelStyle:
                        DSTypography.mobile.disclaimerDefault.copyWith(
                      color: speedFactor == entry.value
                          ? ds.colors.textActionPrimary
                          : ds.colors.textPrimary,
                    ),
                    selectedColor: ds.colors.bgActionPrimary,
                    backgroundColor: ds.colors.bgTertiary,
                    side: BorderSide.none,
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              const SizedBox(width: DSSpacing.sm),
              // Show tokens toggle
              Text(
                'Tokens',
                style: DSTypography.mobile.disclaimerDefault.copyWith(
                  color: ds.colors.textTertiary,
                ),
              ),
              Switch(
                value: showTokens,
                onChanged: onShowTokensChanged,
                activeThumbColor: ds.colors.bgActionPrimary,
              ),
            ],
          ),
        ),
      );
}

/// Section header with title and subtle divider.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.ds,
  });

  final String title;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: DSTypography.mobile.headingSmall.copyWith(
              color: ds.colors.textPrimary,
            ),
          ),
          const SizedBox(height: DSSpacing.xs2),
          Divider(
            height: 1,
            color: ds.colors.borderPrimary,
          ),
        ],
      );
}

/// Reusable demo card with DS surface styling.
class _DemoCard extends StatelessWidget {
  const _DemoCard({
    required this.ds,
    required this.child,
    this.padding = DSSpacing.md,
  });

  final DSThemeExtension ds;
  final Widget child;
  final double padding;

  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: ds.colors.bgSecondary,
          borderRadius: DSBorderRadius.xl,
          boxShadow: ds.isDark
              ? DSShadows.dark.shadow200
              : DSShadows.light.shadow200,
        ),
        child: child,
      );
}

/// Token label text widget.
class _TokenLabel extends StatelessWidget {
  const _TokenLabel(
    this.text, {
    required this.ds,
  });

  final String text;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: DSSpacing.xs2),
        child: Text(
          text,
          style: DSTypography.mobile.disclaimerSmall.copyWith(
            color: ds.colors.textTertiary,
            fontStyle: FontStyle.italic,
          ),
        ),
      );
}

/// Small pill-shaped button.
class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    required this.ds,
    required this.onTap,
  });

  final String label;
  final DSThemeExtension ds;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: DSSpacing.sm,
            vertical: DSSpacing.xs2,
          ),
          decoration: BoxDecoration(
            color: ds.colors.bgActionPrimary,
            borderRadius: DSBorderRadius.full,
          ),
          child: Text(
            label,
            style: DSTypography.mobile.disclaimerDefault.copyWith(
              color: ds.colors.textActionPrimary,
            ),
          ),
        ),
      );
}

/// Transition destination screen.
class _TransitionDestination extends StatelessWidget {
  const _TransitionDestination({
    required this.title,
    required this.ds,
  });

  final String title;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: ds.colors.bgPrimary,
        appBar: AppBar(
          backgroundColor: ds.colors.bgPrimary,
          foregroundColor: ds.colors.textPrimary,
          title: Text(
            title,
            style: DSTypography.mobile.lineDefaultMedium.copyWith(
              color: ds.colors.textPrimary,
            ),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 64,
                color: ds.colors.chartGreenSeries3rd,
              ),
              const SizedBox(height: DSSpacing.md),
              Text(
                title,
                style: DSTypography.mobile.headingSmall.copyWith(
                  color: ds.colors.textPrimary,
                ),
              ),
              const SizedBox(height: DSSpacing.xs),
              Text(
                'Tap back to see exit transition',
                style: DSTypography.mobile.lineSmallRegular.copyWith(
                  color: ds.colors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      );
}

/// Animated bar for duration comparison.
class _DurationBar extends StatefulWidget {
  const _DurationBar({
    required this.label,
    required this.duration,
    required this.color,
    required this.ds,
    super.key,
  });

  final String label;
  final Duration duration;
  final Color color;
  final DSThemeExtension ds;

  @override
  State<_DurationBar> createState() => _DurationBarState();
}

class _DurationBarState extends State<_DurationBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _width;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _width = CurvedAnimation(
      parent: _controller,
      curve: DSMotion.curveStandard,
    );
    // Small delay so the user sees the bar start from zero.
    unawaited(
      Future<void>.delayed(
        const Duration(milliseconds: 100),
        () {
          if (mounted) unawaited(_controller.forward());
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '${widget.label}\n${widget.duration.inMilliseconds}ms',
              style: DSTypography.mobile.disclaimerDefault.copyWith(
                color: widget.ds.colors.textTertiary,
              ),
            ),
          ),
          Expanded(
            child: AnimatedBuilder(
              animation: _width,
              builder: (context, child) => FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: _width.value,
                child: Container(
                  height: 20,
                  decoration: BoxDecoration(
                    color: widget.color,
                    borderRadius: DSBorderRadius.full,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
}

/// Animated dot that moves left-to-right for curve comparison.
class _CurveDotRow extends StatefulWidget {
  const _CurveDotRow({
    required this.label,
    required this.curve,
    required this.duration,
    required this.color,
    required this.ds,
    required this.showToken,
    required this.tokenName,
    super.key,
  });

  final String label;
  final Curve curve;
  final Duration duration;
  final Color color;
  final DSThemeExtension ds;
  final bool showToken;
  final String tokenName;

  @override
  State<_CurveDotRow> createState() => _CurveDotRowState();
}

class _CurveDotRowState extends State<_CurveDotRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _position;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _position = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
    unawaited(
      Future<void>.delayed(
        const Duration(milliseconds: 100),
        () {
          if (mounted) unawaited(_controller.forward());
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 80,
                child: Text(
                  widget.label,
                  style: DSTypography.mobile.disclaimerDefault.copyWith(
                    color: widget.ds.colors.textTertiary,
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                  height: 24,
                  child: AnimatedBuilder(
                    animation: _position,
                    builder: (context, child) => Align(
                      alignment: Alignment(
                        -1.0 + 2.0 * _position.value,
                        0,
                      ),
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: widget.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (widget.showToken)
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: _TokenLabel(
                'DSMotion.${widget.tokenName}',
                ds: widget.ds,
              ),
            ),
        ],
      );
}

// ═══════════════════════════════════════════════════════════════════
//  DATA CLASSES
// ═══════════════════════════════════════════════════════════════════

class _CurveEntry {
  const _CurveEntry(this.label, this.curve, this.tokenName);

  final String label;
  final Curve curve;
  final String tokenName;
}

class _DurationEntry {
  const _DurationEntry(this.label, this.duration);

  final String label;
  final Duration duration;
}
