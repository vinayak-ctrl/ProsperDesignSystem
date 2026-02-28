import 'dart:async';

import 'package:flutter/material.dart';

import '../../../design_system/motion/ds_animated_press.dart';
import '../../../design_system/motion/ds_fade_in.dart';
import '../../../design_system/motion/ds_slide_fade_in.dart';
import '../../../design_system/radius/ds_radius.dart';
import '../../../design_system/spacing/ds_spacing.dart';
import '../../../design_system/theme/ds_theme_extension.dart';
import '../../../design_system/tokens/ds_motion.dart';
import '../../../design_system/typography/ds_typography.dart';

// ═══════════════════════════════════════════════════════════════════
//  FADE & SLIDE EXAMPLE — Activity Feed
// ═══════════════════════════════════════════════════════════════════

/// Activity Feed screen showcasing [DSFadeIn] and [DSSlideFadeIn] animations.
///
/// Demonstrates:
/// - Bell icon fade-in on load
/// - Summary banner slide-in from top
/// - Unread notification cards slide-in from right with stagger
/// - Earlier items fade-in with stagger
/// - Slide direction showcase (2×2 grid with tap-to-replay)
/// - Global replay FAB to re-trigger all animations
class FadeSlideExample extends StatefulWidget {
  const FadeSlideExample({super.key, this.showTokens = false});

  final bool showTokens;

  @override
  State<FadeSlideExample> createState() => _FadeSlideExampleState();
}

class _FadeSlideExampleState extends State<FadeSlideExample> {
  /// Changing this key re-mounts the entire scrollable body,
  /// replaying every animation from scratch.
  Key _replayKey = UniqueKey();

  void _replayAll() {
    setState(() {
      _replayKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return Scaffold(
      backgroundColor: ds.colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: ds.colors.bgPrimary,
        foregroundColor: ds.colors.textPrimary,
        elevation: 0,
        title: Text(
          'Activity',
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
          // Bell icon fades in on load
          DSFadeIn(
            duration: DSMotion.fadeInDuration,
            curve: DSMotion.fadeInCurve,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.notifications_outlined,
                    color: ds.colors.iconPrimary,
                  ),
                  onPressed: () {},
                ),
                // Badge "3"
                Positioned(
                  top: DSSpacing.xs,
                  right: DSSpacing.xs,
                  child: Container(
                    width: DSSpacing.lg,
                    height: DSSpacing.lg,
                    decoration: BoxDecoration(
                      color: ds.colors.signalTextNegative,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '3',
                      style: DSTypography.mobile.disclaimerSmall.copyWith(
                        color: ds.colors.mainAlwaysWhite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        key: _replayKey,
        padding: const EdgeInsets.only(bottom: DSSpacing.xl8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── SECTION 1: Summary Banner ──
            _SummaryBanner(ds: ds),

            const SizedBox(height: DSSpacing.xl),

            // ── SECTION 2: Unread Notifications ──
            _SectionHeader(
              ds: ds,
              title: 'New',
              showDot: true,
              dotColor: ds.colors.signalTextPositive,
            ),
            const SizedBox(height: DSSpacing.sm),
            _UnreadNotifications(ds: ds),

            const SizedBox(height: DSSpacing.xl),

            // ── SECTION 3: Earlier ──
            _SectionHeader(ds: ds, title: 'Earlier'),
            const SizedBox(height: DSSpacing.sm),
            _EarlierItems(ds: ds),

            const SizedBox(height: DSSpacing.xl),

            // ── SECTION 4: Slide Direction Showcase ──
            _SlideDirectionShowcase(ds: ds),

            const SizedBox(height: DSSpacing.xl),

            // ── Token label ──
            Center(
              child: Padding(
                padding: DSSpacing.md.horizontal,
                child: Text(
                  'DSSlideFadeIn · DSFadeIn · DSMotion.curveEnter · 300ms',
                  style: DSTypography.mobile.disclaimerDefault.copyWith(
                    color: ds.colors.textTertiary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: DSAnimatedPress(
        scaleDown: 0.94,
        onTap: _replayAll,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: DSSpacing.md,
            vertical: DSSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: ds.colors.bgActionPrimary,
            borderRadius: DSBorderRadius.full,
            boxShadow: ds.shadows.shadow400,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.replay_rounded,
                size: DSSpacing.lg,
                color: ds.colors.textActionPrimary,
              ),
              const SizedBox(width: DSSpacing.xs),
              Text(
                'Replay',
                style: DSTypography.mobile.lineSmallBold.copyWith(
                  color: ds.colors.textActionPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  SECTION HEADER
// ═══════════════════════════════════════════════════════════════════

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.ds,
    required this.title,
    this.showDot = false,
    this.dotColor,
  });

  final DSThemeExtension ds;
  final String title;
  final bool showDot;
  final Color? dotColor;

  @override
  Widget build(BuildContext context) => Padding(
        padding: DSSpacing.md.horizontal,
        child: Row(
          children: [
            if (showDot) ...[
              Container(
                width: DSSpacing.xs,
                height: DSSpacing.xs,
                decoration: BoxDecoration(
                  color: dotColor ?? ds.colors.signalTextPositive,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: DSSpacing.xs),
            ],
            Text(
              title,
              style: DSTypography.mobile.lineSmallBold.copyWith(
                color: ds.colors.textSecondary,
              ),
            ),
          ],
        ),
      );
}

// ═══════════════════════════════════════════════════════════════════
//  SECTION 1 — SUMMARY BANNER
// ═══════════════════════════════════════════════════════════════════

class _SummaryBanner extends StatelessWidget {
  const _SummaryBanner({required this.ds});

  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => DSSlideFadeIn(
      fromDirection: DSSlideDirection.down,
      duration: DSMotion.comfortable,
      curve: DSMotion.curveEmphasized,
      slideOffset: 0.06,
      child: Padding(
        padding: DSSpacing.md.horizontal,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(DSSpacing.md),
          decoration: BoxDecoration(
            color: ds.colors.bgSecondary,
            borderRadius: DSBorderRadius.xl,
            border: Border.all(color: ds.colors.borderPrimary),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your portfolio is up today 🚀',
                style: DSTypography.mobile.lineDefaultMedium.copyWith(
                  color: ds.colors.textSecondary,
                ),
              ),
              const SizedBox(height: DSSpacing.xs),
              Text(
                '+₹ 3,240 (2.4%)',
                style: DSTypography.mobile.headingDefault.copyWith(
                  color: ds.colors.signalTextPositive,
                ),
              ),
              const SizedBox(height: DSSpacing.xs2),
              Text(
                'Compared to yesterday',
                style: DSTypography.mobile.lineSmallRegular.copyWith(
                  color: ds.colors.textTertiary,
                ),
              ),
              const SizedBox(height: DSSpacing.sm),
              // Sparkline placeholder
              SizedBox(
                height: DSSpacing.xs2,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: DSBorderRadius.full,
                    gradient: LinearGradient(
                      colors: [
                        ds.colors.signalTextPositive.withValues(alpha: 0.3),
                        ds.colors.signalTextPositive,
                      ],
                    ),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
}

// ═══════════════════════════════════════════════════════════════════
//  SECTION 2 — UNREAD NOTIFICATIONS
// ═══════════════════════════════════════════════════════════════════

/// Data model for a notification card.
class _NotificationData {
  const _NotificationData({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.borderColor,
  });

  final String emoji;
  final String title;
  final String subtitle;
  final String time;
  final Color Function(DSThemeExtension ds) borderColor;
}

class _UnreadNotifications extends StatelessWidget {
  const _UnreadNotifications({required this.ds});

  final DSThemeExtension ds;

  static final _items = <_NotificationData>[
    _NotificationData(
      emoji: '🔔',
      title: 'SIP of ₹5,000 debited',
      subtitle: 'Axis Mutual Fund',
      time: '2 min ago',
      borderColor: (ds) => ds.colors.chartBlueSeries3rd,
    ),
    _NotificationData(
      emoji: '📈',
      title: 'Nifty50 up 1.2% today',
      subtitle: 'Market Update',
      time: '15 min ago',
      borderColor: (ds) => ds.colors.signalTextPositive,
    ),
    _NotificationData(
      emoji: '⚠️',
      title: 'KYC expiring in 7 days',
      subtitle: 'Action required',
      time: '1 hr ago',
      borderColor: (ds) => ds.colors.signalTextWarning,
    ),
  ];

  @override
  Widget build(BuildContext context) => Padding(
        padding: DSSpacing.md.horizontal,
        child: Column(
          children: List.generate(_items.length, (index) {
            final item = _items[index];
            // Staggered delays: 0ms, 100ms, 200ms
            final delay = Duration(milliseconds: index * 100);
            return Padding(
              padding: EdgeInsets.only(
                bottom: index < _items.length - 1 ? DSSpacing.sm : 0,
              ),
              child: DSSlideFadeIn(
                fromDirection: DSSlideDirection.right,
                delay: delay,
                duration: DSMotion.standard,
                curve: DSMotion.curveEnter,
                child: _NotificationCard(
                  ds: ds,
                  data: item,
                ),
              ),
            );
          }),
        ),
      );
}

class _NotificationCard extends StatefulWidget {
  const _NotificationCard({
    required this.ds,
    required this.data,
  });

  final DSThemeExtension ds;
  final _NotificationData data;

  @override
  State<_NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<_NotificationCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _dismissController;
  late final Animation<double> _dismissOpacity;
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    _dismissController = AnimationController(
      duration: DSMotion.quick,
      vsync: this,
    );
    _dismissOpacity = Tween<double>(begin: 1, end: 0).animate(
      CurvedAnimation(
        parent: _dismissController,
        curve: DSMotion.curveExit,
      ),
    );
  }

  @override
  void dispose() {
    _dismissController.dispose();
    super.dispose();
  }

  void _dismiss() {
    if (_dismissed) return;
    _dismissed = true;
    unawaited(_dismissController.forward());
  }

  @override
  Widget build(BuildContext context) {
    final ds = widget.ds;
    final data = widget.data;
    final borderColor = data.borderColor(ds);

    return FadeTransition(
      opacity: _dismissOpacity,
      child: DSAnimatedPress(
        onTap: _dismiss,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: ds.colors.bgPrimary,
            borderRadius: DSBorderRadius.xl,
            border: Border.all(color: ds.colors.borderPrimary),
            boxShadow: ds.shadows.shadow200,
          ),
          child: ClipRRect(
            borderRadius: DSBorderRadius.xl,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: borderColor,
                    width: DSSpacing.xs2,
                  ),
                ),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: DSSpacing.md,
                vertical: DSSpacing.sm,
              ),
              child: Row(
                children: [
                  Text(
                    data.emoji,
                    style: const TextStyle(fontSize: DSSpacing.xl),
                  ),
                  const SizedBox(width: DSSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.title,
                          style:
                              DSTypography.mobile.lineSmallBold.copyWith(
                            color: ds.colors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: DSSpacing.xs2),
                        Text(
                          '${data.subtitle} · ${data.time}',
                          style: DSTypography.mobile.disclaimerDefault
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
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  SECTION 3 — EARLIER ITEMS
// ═══════════════════════════════════════════════════════════════════

class _EarlierItemData {
  const _EarlierItemData({
    required this.emoji,
    required this.title,
    required this.time,
  });

  final String emoji;
  final String title;
  final String time;
}

const _earlierItems = <_EarlierItemData>[
  _EarlierItemData(
    emoji: '✅',
    title: 'Rent payment successful  ₹18,000',
    time: 'Yesterday',
  ),
  _EarlierItemData(
    emoji: '💳',
    title: 'Credit card bill due in 3 days',
    time: 'Yesterday',
  ),
  _EarlierItemData(
    emoji: '🎯',
    title: 'Goal: House fund 68% complete',
    time: '2 days ago',
  ),
  _EarlierItemData(
    emoji: '📊',
    title: 'Monthly report ready to view',
    time: '3 days ago',
  ),
  _EarlierItemData(
    emoji: '💰',
    title: 'Dividend credited ₹240',
    time: '4 days ago',
  ),
];

class _EarlierItems extends StatelessWidget {
  const _EarlierItems({required this.ds});

  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Padding(
        padding: DSSpacing.md.horizontal,
        child: Column(
          children: List.generate(_earlierItems.length, (index) {
          final item = _earlierItems[index];
          final delay = DSMotion.staggerDelay * index;
          return DSFadeIn(
            delay: delay,
            duration: DSMotion.fadeInDuration,
            curve: DSMotion.fadeInCurve,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: DSSpacing.sm),
                  child: Row(
                    children: [
                      Text(
                        item.emoji,
                        style: const TextStyle(fontSize: DSSpacing.lg),
                      ),
                      const SizedBox(width: DSSpacing.sm),
                      Expanded(
                        child: Text(
                          item.title,
                          style: DSTypography.mobile.lineSmallMedium
                              .copyWith(
                            color: ds.colors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: DSSpacing.xs),
                      Text(
                        item.time,
                        style: DSTypography.mobile.disclaimerDefault
                            .copyWith(
                          color: ds.colors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (index < _earlierItems.length - 1)
                  Divider(
                    height: DSSpacing.px,
                    color: ds.colors.borderPrimary,
                  ),
              ],
            ),
          );
        }),
      ),
    );
}

// ═══════════════════════════════════════════════════════════════════
//  SECTION 4 — SLIDE DIRECTION SHOWCASE
// ═══════════════════════════════════════════════════════════════════

class _DirectionEntry {
  const _DirectionEntry({
    required this.label,
    required this.arrow,
    required this.direction,
  });

  final String label;
  final IconData arrow;
  final DSSlideDirection direction;
}

const _directions = <_DirectionEntry>[
  _DirectionEntry(
    label: 'from bottom',
    arrow: Icons.arrow_upward_rounded,
    direction: DSSlideDirection.up,
  ),
  _DirectionEntry(
    label: 'from top',
    arrow: Icons.arrow_downward_rounded,
    direction: DSSlideDirection.down,
  ),
  _DirectionEntry(
    label: 'from left',
    arrow: Icons.arrow_forward_rounded,
    direction: DSSlideDirection.left,
  ),
  _DirectionEntry(
    label: 'from right',
    arrow: Icons.arrow_back_rounded,
    direction: DSSlideDirection.right,
  ),
];

class _SlideDirectionShowcase extends StatelessWidget {
  const _SlideDirectionShowcase({required this.ds});

  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Padding(
        padding: DSSpacing.md.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Slide Directions',
              style: DSTypography.mobile.lineSmallBold.copyWith(
                color: ds.colors.textSecondary,
              ),
            ),
            const SizedBox(height: DSSpacing.sm),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: DSSpacing.sm,
              crossAxisSpacing: DSSpacing.sm,
              childAspectRatio: 2.2,
              children: _directions
                  .map((entry) => _DirectionCard(ds: ds, entry: entry))
                  .toList(),
            ),
          ],
        ),
      );
}

class _DirectionCard extends StatefulWidget {
  const _DirectionCard({
    required this.ds,
    required this.entry,
  });

  final DSThemeExtension ds;
  final _DirectionEntry entry;

  @override
  State<_DirectionCard> createState() => _DirectionCardState();
}

class _DirectionCardState extends State<_DirectionCard> {
  Key _animKey = UniqueKey();

  void _replay() {
    setState(() {
      _animKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = widget.ds;
    final entry = widget.entry;

    return DSAnimatedPress(
      onTap: _replay,
      child: DSSlideFadeIn(
        key: _animKey,
        fromDirection: entry.direction,
        duration: DSMotion.standard,
        curve: DSMotion.curveEnter,
        child: Container(
          decoration: BoxDecoration(
            color: ds.colors.bgSecondary,
            borderRadius: DSBorderRadius.xl,
            border: Border.all(color: ds.colors.borderPrimary),
          ),
          padding: const EdgeInsets.all(DSSpacing.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                entry.arrow,
                size: DSSpacing.xl,
                color: ds.colors.iconPrimary,
              ),
              const SizedBox(height: DSSpacing.xs2),
              Text(
                entry.label,
                style: DSTypography.mobile.disclaimerDefault.copyWith(
                  color: ds.colors.textTertiary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
