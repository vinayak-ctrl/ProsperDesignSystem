import 'dart:async';

import 'package:flutter/material.dart';

import '../../../design_system/motion/ds_animated_press.dart';
import '../../../design_system/motion/ds_fade_in.dart';
import '../../../design_system/motion/ds_page_route.dart';
import '../../../design_system/motion/ds_slide_fade_in.dart';
import '../../../design_system/motion/ds_staggered_list.dart';
import '../../../design_system/radius/ds_radius.dart';
import '../../../design_system/shadows/ds_shadows.dart';
import '../../../design_system/spacing/ds_spacing.dart';
import '../../../design_system/theme/ds_theme_extension.dart';
import '../../../design_system/tokens/ds_motion.dart';
import '../../../design_system/typography/ds_typography.dart';

// ═══════════════════════════════════════════════════════════════════
//  PAGE TRANSITION EXAMPLE — Entry point
// ═══════════════════════════════════════════════════════════════════

/// Realistic multi-screen flow demonstrating page transitions.
///
/// Screen A — Home Feed (entry)
/// Screen B — Transaction Detail (via balance card / transaction tap)
/// Screen C — Profile (via avatar icon)
class PageTransitionExample extends StatelessWidget {
  const PageTransitionExample({super.key, this.showTokens = false});

  final bool showTokens;

  @override
  Widget build(BuildContext context) =>
      _ScreenA(showTokens: showTokens);
}

// ═══════════════════════════════════════════════════════════════════
//  SCREEN A — HOME FEED
// ═══════════════════════════════════════════════════════════════════

class _ScreenA extends StatelessWidget {
  const _ScreenA({required this.showTokens});

  final bool showTokens;

  static const _quickActions = <_QuickAction>[
    _QuickAction(Icons.arrow_upward_rounded, 'Send'),
    _QuickAction(Icons.arrow_downward_rounded, 'Receive'),
    _QuickAction(Icons.receipt_long_rounded, 'Pay'),
    _QuickAction(Icons.history_rounded, 'History'),
  ];

  static const _transactions = <_TransactionData>[
    _TransactionData(
      icon: Icons.shopping_bag_rounded,
      name: 'Amazon',
      amount: '- ₹ 12,500',
      date: 'Today, 2:30 PM',
      isDebit: true,
    ),
    _TransactionData(
      icon: Icons.fastfood_rounded,
      name: 'Swiggy',
      amount: '- ₹ 450',
      date: 'Today, 12:15 PM',
      isDebit: true,
    ),
    _TransactionData(
      icon: Icons.account_balance_rounded,
      name: 'Salary Credit',
      amount: '+ ₹ 1,20,000',
      date: 'Yesterday',
      isDebit: false,
    ),
    _TransactionData(
      icon: Icons.local_gas_station_rounded,
      name: 'HP Petrol',
      amount: '- ₹ 2,800',
      date: '25 Feb',
      isDebit: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return Scaffold(
      backgroundColor: ds.colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: ds.colors.bgPrimary,
        surfaceTintColor: Colors.transparent,
        foregroundColor: ds.colors.textPrimary,
        title: Text(
          'Home',
          style: DSTypography.mobile.lineDefaultBold.copyWith(
            color: ds.colors.textPrimary,
          ),
        ),
        actions: [
          DSAnimatedPress(
            onTap: () => _openProfile(context, ds),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: ds.colors.chartPurpleSeries3rd.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person_rounded,
                size: 20,
                color: ds.colors.chartPurpleSeries3rd,
              ),
            ),
          ),
          const SizedBox(width: DSSpacing.md),
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: DSSpacing.md,
              vertical: DSSpacing.sm,
            ),
            children: [
              // ── Greeting ──
              DSSlideFadeIn(
                child: Text(
                  'Good morning, Vinayak 👋',
                  style: DSTypography.mobile.headingSmall.copyWith(
                    color: ds.colors.textPrimary,
                  ),
                ),
              ),

              const SizedBox(height: DSSpacing.md),

              // ── Balance Card ──
              DSSlideFadeIn(
                delay: const Duration(milliseconds: 80),
                duration: DSMotion.comfortable,
                curve: DSMotion.curveEmphasized,
                child: DSAnimatedPress(
                  onTap: () => _openTransactionDetail(
                    context,
                    ds,
                    _transactions.first,
                  ),
                  child: _BalanceCard(ds: ds),
                ),
              ),

              const SizedBox(height: DSSpacing.xl),

              // ── Quick Actions ──
              DSSlideFadeIn(
                delay: const Duration(milliseconds: 160),
                child: Text(
                  'Quick Actions',
                  style: DSTypography.mobile.lineSmallBold.copyWith(
                    color: ds.colors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: DSSpacing.sm),
              SizedBox(
                height: 80,
                child: DSStaggeredList(
                  fromDirection: DSSlideDirection.left,
                  children: [
                    Row(
                      children: [
                        for (int i = 0; i < _quickActions.length; i++) ...[
                          if (i > 0) const SizedBox(width: DSSpacing.sm),
                          DSAnimatedPress(
                            onTap: () {},
                            child: _QuickActionChip(
                              action: _quickActions[i],
                              ds: ds,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: DSSpacing.xl),

              // ── Recent Transactions Header ──
              DSSlideFadeIn(
                delay: const Duration(milliseconds: 240),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Transactions',
                      style: DSTypography.mobile.lineSmallBold.copyWith(
                        color: ds.colors.textPrimary,
                      ),
                    ),
                    Text(
                      'See All',
                      style: DSTypography.mobile.lineSmallMedium.copyWith(
                        color: ds.colors.chartBlueSeries3rd,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: DSSpacing.sm),

              // ── Transaction List ──
              DSStaggeredList(
                staggerDelay: DSMotion.staggerDelay,
                children: [
                  for (final tx in _transactions)
                    Padding(
                      padding: const EdgeInsets.only(bottom: DSSpacing.xs),
                      child: DSAnimatedPress(
                        onTap: () =>
                            _openTransactionDetail(context, ds, tx),
                        child: _TransactionRow(tx: tx, ds: ds),
                      ),
                    ),
                ],
              ),

              // Bottom padding for overlay
              const SizedBox(height: DSSpacing.xl4),
            ],
          ),
          // ── Token Overlay ──
          if (showTokens)
            Positioned(
              left: DSSpacing.md,
              right: DSSpacing.md,
              bottom: DSSpacing.md,
              child: _TokenOverlay(
                label:
                    'DSMotion.pageEnter · ${DSMotion.pageEnterDuration.inMilliseconds}ms · easeOut',
              ),
            ),
        ],
      ),
    );
  }

  void _openTransactionDetail(
    BuildContext context,
    DSThemeExtension ds,
    _TransactionData tx,
  ) {
    Navigator.of(context).push(
      DSPageRoute(
        builder: (_) => _ScreenB(
          showTokens: showTokens,
          transaction: tx,
        ),
      ),
    );
  }

  void _openProfile(BuildContext context, DSThemeExtension ds) {
    Navigator.of(context).push(
      DSPageRoute(
        enterDuration: DSMotion.modalEnterDuration,
        enterCurve: DSMotion.modalEnterCurve,
        builder: (_) => _ScreenC(showTokens: showTokens),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  SCREEN B — TRANSACTION DETAIL
// ═══════════════════════════════════════════════════════════════════

class _ScreenB extends StatelessWidget {
  const _ScreenB({
    required this.showTokens,
    required this.transaction,
  });

  final bool showTokens;
  final _TransactionData transaction;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return Scaffold(
      backgroundColor: ds.colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: ds.colors.bgPrimary,
        surfaceTintColor: Colors.transparent,
        foregroundColor: ds.colors.textPrimary,
        title: Text(
          'Transaction Detail',
          style: DSTypography.mobile.lineDefaultBold.copyWith(
            color: ds.colors.textPrimary,
          ),
        ),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: DSSpacing.md,
              vertical: DSSpacing.md,
            ),
            children: [
              const SizedBox(height: DSSpacing.xl),

              // ── Large Amount ──
              Center(
                child: DSSlideFadeIn(
                  duration: DSMotion.comfortable,
                  curve: DSMotion.curveEmphasized,
                  child: Text(
                    transaction.amount.replaceAll(RegExp(r'[+-]\s*'), '₹ '),
                    style: DSTypography.mobile.numberDefault.copyWith(
                      color: ds.colors.textPrimary,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: DSSpacing.sm),

              // ── Status Badge ──
              Center(
                child: _StatusBadge(ds: ds),
              ),

              const SizedBox(height: DSSpacing.xl2),

              // ── Timeline ──
              const DSStaggeredList(
                children: [
                  _TimelineStep(
                    title: 'Initiated',
                    subtitle: 'Today, 2:30 PM',
                    isCompleted: true,
                    isFirst: true,
                  ),
                  _TimelineStep(
                    title: 'Processing',
                    subtitle: 'Today, 2:30 PM',
                    isCompleted: true,
                  ),
                  _TimelineStep(
                    title: 'Completed',
                    subtitle: 'Today, 2:31 PM',
                    isCompleted: true,
                    isLast: true,
                  ),
                ],
              ),

              const SizedBox(height: DSSpacing.xl),

              // ── Merchant Info Card ──
              DSSlideFadeIn(
                delay: const Duration(milliseconds: 240),
                duration: DSMotion.comfortable,
                child: _MerchantInfoCard(
                  ds: ds,
                  transaction: transaction,
                ),
              ),

              const SizedBox(height: DSSpacing.xl),

              // ── Download Receipt Button ──
              DSSlideFadeIn(
                delay: const Duration(milliseconds: 320),
                child: DSAnimatedPress(
                  onTap: () {},
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: DSSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color: ds.colors.bgActionPrimary,
                      borderRadius: DSBorderRadius.xl,
                    ),
                    child: Center(
                      child: Text(
                        'Download Receipt',
                        style:
                            DSTypography.mobile.lineDefaultMedium.copyWith(
                          color: ds.colors.textActionPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: DSSpacing.xl4),
            ],
          ),
          // ── Token Overlay ──
          if (showTokens)
            Positioned(
              left: DSSpacing.md,
              right: DSSpacing.md,
              bottom: DSSpacing.md,
              child: _TokenOverlay(
                label:
                    'DSPageRoute · pageEnter · ${DSMotion.pageEnterDuration.inMilliseconds}ms · curveEnter',
              ),
            ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  SCREEN C — PROFILE
// ═══════════════════════════════════════════════════════════════════

class _ScreenC extends StatelessWidget {
  const _ScreenC({required this.showTokens});

  final bool showTokens;

  static const _stats = <_StatData>[
    _StatData('Transactions', '142'),
    _StatData('Savings', '₹ 48K'),
    _StatData('Rewards', '2,300'),
  ];

  static const _settings = <_SettingItem>[
    _SettingItem(Icons.account_circle_rounded, 'Account Details'),
    _SettingItem(Icons.lock_rounded, 'Security'),
    _SettingItem(Icons.notifications_rounded, 'Notifications'),
    _SettingItem(Icons.help_outline_rounded, 'Help & Support'),
    _SettingItem(Icons.info_outline_rounded, 'About'),
  ];

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return Scaffold(
      backgroundColor: ds.colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: ds.colors.bgPrimary,
        surfaceTintColor: Colors.transparent,
        foregroundColor: ds.colors.textPrimary,
        title: Text(
          'Profile',
          style: DSTypography.mobile.lineDefaultBold.copyWith(
            color: ds.colors.textPrimary,
          ),
        ),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: DSSpacing.md,
              vertical: DSSpacing.md,
            ),
            children: [
              // ── Avatar + Name ──
              DSSlideFadeIn(
                fromDirection: DSSlideDirection.down,
                duration: DSMotion.comfortable,
                curve: DSMotion.curveEnter,
                child: Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: ds.colors.chartPurpleSeries3rd
                            .withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.person_rounded,
                        size: 36,
                        color: ds.colors.chartPurpleSeries3rd,
                      ),
                    ),
                    const SizedBox(height: DSSpacing.sm),
                    Text(
                      'Vinayak Malkari',
                      style: DSTypography.mobile.headingSmall.copyWith(
                        color: ds.colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: DSSpacing.xs2),
                    Text(
                      'Product Designer',
                      style: DSTypography.mobile.lineSmallRegular.copyWith(
                        color: ds.colors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: DSSpacing.xl),

              // ── Stats Row ──
              DSStaggeredList(
                children: [
                  Row(
                    children: [
                      for (int i = 0; i < _stats.length; i++) ...[
                        if (i > 0) const SizedBox(width: DSSpacing.xs),
                        Expanded(
                          child: _StatCard(stat: _stats[i], ds: ds),
                        ),
                      ],
                    ],
                  ),
                ],
              ),

              const SizedBox(height: DSSpacing.xl),

              // ── Settings List ──
              DSStaggeredList(
                staggerDelay: DSMotion.staggerDelay,
                children: [
                  for (final item in _settings)
                    Padding(
                      padding: const EdgeInsets.only(bottom: DSSpacing.xs),
                      child: DSAnimatedPress(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: DSSpacing.md,
                            vertical: DSSpacing.sm,
                          ),
                          decoration: BoxDecoration(
                            color: ds.colors.bgSecondary,
                            borderRadius: DSBorderRadius.xl,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: ds.colors.bgTertiary,
                                  borderRadius: DSBorderRadius.xl,
                                ),
                                child: Icon(
                                  item.icon,
                                  size: 18,
                                  color: ds.colors.iconPrimary,
                                ),
                              ),
                              const SizedBox(width: DSSpacing.sm),
                              Expanded(
                                child: Text(
                                  item.label,
                                  style: DSTypography
                                      .mobile.lineDefaultRegular
                                      .copyWith(
                                    color: ds.colors.textPrimary,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                size: 20,
                                color: ds.colors.textTertiary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: DSSpacing.xl4),
            ],
          ),
          // ── Token Overlay ──
          if (showTokens)
            Positioned(
              left: DSSpacing.md,
              right: DSSpacing.md,
              bottom: DSSpacing.md,
              child: _TokenOverlay(
                label:
                    'DSPageRoute · modalEnter · ${DSMotion.modalEnterDuration.inMilliseconds}ms · curveEmphasized',
              ),
            ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  SHARED HELPER WIDGETS
// ═══════════════════════════════════════════════════════════════════

/// Token overlay floating label shown when Tokens toggle is ON.
class _TokenOverlay extends StatelessWidget {
  const _TokenOverlay({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    return Center(
      child: DSFadeIn(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: DSSpacing.md,
            vertical: DSSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: ds.colors.bgActionPrimary.withValues(alpha: 0.85),
            borderRadius: DSBorderRadius.full,
          ),
          child: Text(
            label,
            style: DSTypography.mobile.disclaimerSmall.copyWith(
              color: ds.colors.textActionPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

/// Balance card on the Home Feed screen.
class _BalanceCard extends StatefulWidget {
  const _BalanceCard({required this.ds});

  final DSThemeExtension ds;

  @override
  State<_BalanceCard> createState() => _BalanceCardState();
}

class _BalanceCardState extends State<_BalanceCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = widget.ds;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DSSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ds.colors.bgActionPrimary,
            ds.colors.bgActionPrimary.withValues(alpha: 0.85),
          ],
        ),
        borderRadius: DSBorderRadius.xl3,
        boxShadow:
            ds.isDark ? DSShadows.dark.shadow400 : DSShadows.light.shadow400,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Balance',
            style: DSTypography.mobile.lineSmallRegular.copyWith(
              color: ds.colors.textActionPrimary.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: DSSpacing.xs),
          // Shimmer effect on the amount
          AnimatedBuilder(
            animation: _shimmerController,
            builder: (context, child) => ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                    colors: [
                      ds.colors.textActionPrimary,
                      ds.colors.textActionPrimary.withValues(alpha: 0.5),
                      ds.colors.textActionPrimary,
                    ],
                    stops: [
                      (_shimmerController.value - 0.3).clamp(0.0, 1.0),
                      _shimmerController.value,
                      (_shimmerController.value + 0.3).clamp(0.0, 1.0),
                    ],
                  ).createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: child,
              ),
            child: Text(
              '₹ 2,40,000',
              style: DSTypography.mobile.numberDefault.copyWith(
                color: ds.colors.textActionPrimary,
              ),
            ),
          ),
          const SizedBox(height: DSSpacing.xs),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: DSSpacing.xs,
                  vertical: DSSpacing.xs2,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.textActionPrimary.withValues(alpha: 0.15),
                  borderRadius: DSBorderRadius.full,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.trending_up_rounded,
                      size: 14,
                      color: ds.colors.textActionPrimary,
                    ),
                    const SizedBox(width: DSSpacing.xs2),
                    Text(
                      '+12.5% this month',
                      style: DSTypography.mobile.disclaimerDefault.copyWith(
                        color: ds.colors.textActionPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Quick action chip (Send, Receive, Pay, History).
class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({
    required this.action,
    required this.ds,
  });

  final _QuickAction action;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: ds.colors.bgSecondary,
              borderRadius: DSBorderRadius.xl,
              boxShadow: ds.isDark
                  ? DSShadows.dark.shadow200
                  : DSShadows.light.shadow200,
            ),
            child: Icon(
              action.icon,
              size: 22,
              color: ds.colors.iconPrimary,
            ),
          ),
          const SizedBox(height: DSSpacing.xs2),
          Text(
            action.label,
            style: DSTypography.mobile.disclaimerDefault.copyWith(
              color: ds.colors.textSecondary,
            ),
          ),
        ],
      );
}

/// Transaction row in the Home Feed.
class _TransactionRow extends StatelessWidget {
  const _TransactionRow({
    required this.tx,
    required this.ds,
  });

  final _TransactionData tx;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(
          horizontal: DSSpacing.md,
          vertical: DSSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: ds.colors.bgSecondary,
          borderRadius: DSBorderRadius.xl,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: ds.colors.bgTertiary,
                borderRadius: DSBorderRadius.xl,
              ),
              child: Icon(
                tx.icon,
                size: 20,
                color: ds.colors.iconPrimary,
              ),
            ),
            const SizedBox(width: DSSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tx.name,
                    style: DSTypography.mobile.lineSmallMedium.copyWith(
                      color: ds.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: DSSpacing.xs2),
                  Text(
                    tx.date,
                    style: DSTypography.mobile.disclaimerDefault.copyWith(
                      color: ds.colors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              tx.amount,
              style: DSTypography.mobile.lineSmallBold.copyWith(
                color: tx.isDebit
                    ? ds.colors.textPrimary
                    : ds.colors.signalTextPositive,
              ),
            ),
          ],
        ),
      );
}

/// Status badge with spring entrance on Screen B.
class _StatusBadge extends StatefulWidget {
  const _StatusBadge({required this.ds});

  final DSThemeExtension ds;

  @override
  State<_StatusBadge> createState() => _StatusBadgeState();
}

class _StatusBadgeState extends State<_StatusBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: DSMotion.comfortable,
      vsync: this,
    );
    _scale = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: DSMotion.curveSpring,
      ),
    );
    // Delay slightly so the amount text appears first.
    unawaited(
      Future<void>.delayed(
        const Duration(milliseconds: 200),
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
  Widget build(BuildContext context) {
    final ds = widget.ds;

    return ScaleTransition(
      scale: _scale,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: DSSpacing.sm,
          vertical: DSSpacing.xs2,
        ),
        decoration: BoxDecoration(
          color: ds.colors.signalBgPositivePrimary,
          borderRadius: DSBorderRadius.full,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_rounded,
              size: 16,
              color: ds.colors.signalTextPositive,
            ),
            const SizedBox(width: DSSpacing.xs2),
            Text(
              'Success',
              style: DSTypography.mobile.lineSmallBold.copyWith(
                color: ds.colors.signalTextPositive,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Timeline step on the Transaction Detail screen.
class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.title,
    required this.subtitle,
    this.isCompleted = false,
    this.isFirst = false,
    this.isLast = false,
  });

  final String title;
  final String subtitle;
  final bool isCompleted;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline track
          SizedBox(
            width: 32,
            child: Column(
              children: [
                if (!isFirst)
                  Container(
                    width: DSSpacing.pxpx,
                    height: DSSpacing.xs,
                    color: isCompleted
                        ? ds.colors.signalTextPositive
                        : ds.colors.borderPrimary,
                  ),
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? ds.colors.signalBgPositivePrimary
                        : ds.colors.bgTertiary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isCompleted
                          ? ds.colors.signalTextPositive
                          : ds.colors.borderPrimary,
                      width: DSSpacing.pxpx,
                    ),
                  ),
                  child: isCompleted
                      ? Icon(
                          Icons.check_rounded,
                          size: 10,
                          color: ds.colors.signalTextPositive,
                        )
                      : null,
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: DSSpacing.pxpx,
                      color: isCompleted
                          ? ds.colors.signalTextPositive
                          : ds.colors.borderPrimary,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: DSSpacing.sm),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: DSSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: DSTypography.mobile.lineSmallMedium.copyWith(
                      color: ds.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: DSSpacing.xs2),
                  Text(
                    subtitle,
                    style: DSTypography.mobile.disclaimerDefault.copyWith(
                      color: ds.colors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Merchant info card on the Transaction Detail screen.
class _MerchantInfoCard extends StatelessWidget {
  const _MerchantInfoCard({
    required this.ds,
    required this.transaction,
  });

  final DSThemeExtension ds;
  final _TransactionData transaction;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(DSSpacing.md),
        decoration: BoxDecoration(
          color: ds.colors.bgSecondary,
          borderRadius: DSBorderRadius.xl,
          boxShadow:
              ds.isDark ? DSShadows.dark.shadow200 : DSShadows.light.shadow200,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Merchant Details',
              style: DSTypography.mobile.lineSmallBold.copyWith(
                color: ds.colors.textPrimary,
              ),
            ),
            const SizedBox(height: DSSpacing.sm),
            _InfoRow(
              label: 'Name',
              value: transaction.name,
              ds: ds,
            ),
            const SizedBox(height: DSSpacing.xs),
            _InfoRow(
              label: 'Category',
              value: 'Shopping',
              ds: ds,
            ),
            const SizedBox(height: DSSpacing.xs),
            _InfoRow(
              label: 'Reference',
              value: 'TXN20260228143012',
              ds: ds,
            ),
            const SizedBox(height: DSSpacing.xs),
            _InfoRow(
              label: 'Method',
              value: 'UPI',
              ds: ds,
            ),
          ],
        ),
      );
}

/// Info key-value row.
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    required this.ds,
  });

  final String label;
  final String value;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: DSTypography.mobile.lineSmallRegular.copyWith(
              color: ds.colors.textTertiary,
            ),
          ),
          Text(
            value,
            style: DSTypography.mobile.lineSmallMedium.copyWith(
              color: ds.colors.textPrimary,
            ),
          ),
        ],
      );
}

/// Stat card on the Profile screen.
class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.stat,
    required this.ds,
  });

  final _StatData stat;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(
          horizontal: DSSpacing.sm,
          vertical: DSSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: ds.colors.bgSecondary,
          borderRadius: DSBorderRadius.xl,
          boxShadow:
              ds.isDark ? DSShadows.dark.shadow200 : DSShadows.light.shadow200,
        ),
        child: Column(
          children: [
            Text(
              stat.value,
              style: DSTypography.mobile.headingSmall.copyWith(
                color: ds.colors.textPrimary,
              ),
            ),
            const SizedBox(height: DSSpacing.xs2),
            Text(
              stat.label,
              style: DSTypography.mobile.disclaimerDefault.copyWith(
                color: ds.colors.textTertiary,
              ),
            ),
          ],
        ),
      );
}

// ═══════════════════════════════════════════════════════════════════
//  DATA CLASSES
// ═══════════════════════════════════════════════════════════════════

class _QuickAction {
  const _QuickAction(this.icon, this.label);

  final IconData icon;
  final String label;
}

class _TransactionData {
  const _TransactionData({
    required this.icon,
    required this.name,
    required this.amount,
    required this.date,
    required this.isDebit,
  });

  final IconData icon;
  final String name;
  final String amount;
  final String date;
  final bool isDebit;
}

class _StatData {
  const _StatData(this.label, this.value);

  final String label;
  final String value;
}

class _SettingItem {
  const _SettingItem(this.icon, this.label);

  final IconData icon;
  final String label;
}
