import 'dart:async';

import 'package:flutter/material.dart';

import '../../../design_system/motion/ds_animated_press.dart';
import '../../../design_system/motion/ds_fade_in.dart';
import '../../../design_system/motion/ds_slide_fade_in.dart';
import '../../../design_system/motion/ds_staggered_list.dart';
import '../../../design_system/radius/ds_radius.dart';
import '../../../design_system/spacing/ds_spacing.dart';
import '../../../design_system/theme/ds_theme_extension.dart';
import '../../../design_system/tokens/ds_motion.dart';
import '../../../design_system/typography/ds_typography.dart';

// ──────────────────────────────────────────────────────────────────────────────
// Data model
// ──────────────────────────────────────────────────────────────────────────────

enum _TransactionType { debit, credit }

class _Transaction {
  const _Transaction({
    required this.emoji,
    required this.merchant,
    required this.date,
    required this.amount,
    required this.type,
    required this.category,
    this.upiRef,
  });

  final String emoji;
  final String merchant;
  final String date;
  final String amount;
  final _TransactionType type;
  final String category;
  final String? upiRef;
}

// ──────────────────────────────────────────────────────────────────────────────
// Mock data
// ──────────────────────────────────────────────────────────────────────────────

const _kFilterLabels = ['All', 'UPI', 'Cards', 'EMI', 'Subscriptions'];

const _kTransactions = <_Transaction>[
  _Transaction(
    emoji: '🛒',
    merchant: 'Swiggy',
    date: 'Today 12:30',
    amount: '₹ 340',
    type: _TransactionType.debit,
    category: 'UPI',
    upiRef: 'UPI/426718394521',
  ),
  _Transaction(
    emoji: '💰',
    merchant: 'Salary Credit',
    date: '1 Mar',
    amount: '₹ 85,000',
    type: _TransactionType.credit,
    category: 'UPI',
    upiRef: 'NEFT/HDFC0001234',
  ),
  _Transaction(
    emoji: '🏥',
    merchant: 'Apollo Pharmacy',
    date: '28 Feb',
    amount: '₹ 1,240',
    type: _TransactionType.debit,
    category: 'Cards',
    upiRef: 'UPI/329174826510',
  ),
  _Transaction(
    emoji: '📱',
    merchant: 'Airtel Postpaid',
    date: '27 Feb',
    amount: '₹ 599',
    type: _TransactionType.debit,
    category: 'Subscriptions',
    upiRef: 'UPI/817294615032',
  ),
  _Transaction(
    emoji: '🛍',
    merchant: 'Myntra',
    date: '26 Feb',
    amount: '₹ 2,399',
    type: _TransactionType.debit,
    category: 'Cards',
    upiRef: 'UPI/514926378410',
  ),
  _Transaction(
    emoji: '☕',
    merchant: 'Starbucks',
    date: '25 Feb',
    amount: '₹ 480',
    type: _TransactionType.debit,
    category: 'UPI',
    upiRef: 'UPI/692184573021',
  ),
  _Transaction(
    emoji: '🚗',
    merchant: 'Uber',
    date: '24 Feb',
    amount: '₹ 220',
    type: _TransactionType.debit,
    category: 'UPI',
    upiRef: 'UPI/281947365012',
  ),
  _Transaction(
    emoji: '📺',
    merchant: 'Netflix',
    date: '23 Feb',
    amount: '₹ 649',
    type: _TransactionType.debit,
    category: 'Subscriptions',
    upiRef: 'UPI/739261845021',
  ),
];

// ──────────────────────────────────────────────────────────────────────────────
// Main screen
// ──────────────────────────────────────────────────────────────────────────────

/// Fintech transaction history screen demonstrating DSStaggeredList,
/// DSAnimatedPress, DSSlideFadeIn, and DSMotion tokens.
class StaggeredListExample extends StatefulWidget {
  const StaggeredListExample({super.key, this.showTokens = false});

  final bool showTokens;

  @override
  State<StaggeredListExample> createState() => _StaggeredListExampleState();
}

class _StaggeredListExampleState extends State<StaggeredListExample>
    with SingleTickerProviderStateMixin {
  int _selectedFilter = 0;

  /// Key used to replay the staggered list when the filter changes.
  final GlobalKey<DSStaggeredListState> _listKey =
      GlobalKey<DSStaggeredListState>();

  /// Controller for the list fade-out / fade-in on filter change.
  late final AnimationController _listFadeController;
  late final Animation<double> _listFadeAnimation;

  /// Stagger delay used in the list (80ms as requested).
  static const Duration _staggerDelay = Duration(milliseconds: 80);

  List<_Transaction> _filteredTransactions = _kTransactions;

  @override
  void initState() {
    super.initState();
    _listFadeController = AnimationController(
      duration: DSMotion.quick,
      vsync: this,
      value: 1,
    );
    _listFadeAnimation = CurvedAnimation(
      parent: _listFadeController,
      curve: DSMotion.curveStandard,
    );
  }

  @override
  void dispose() {
    _listFadeController.dispose();
    super.dispose();
  }

  Future<void> _onFilterChanged(int index) async {
    if (index == _selectedFilter) return;

    // Fade list out
    await _listFadeController.reverse();

    if (!mounted) return;

    setState(() {
      _selectedFilter = index;
      final label = _kFilterLabels[index];
      _filteredTransactions = label == 'All'
          ? _kTransactions
          : _kTransactions
              .where((t) => t.category == label)
              .toList(growable: false);
    });

    // Replay stagger + fade back in
    _listKey.currentState?.replay();
    unawaited(_listFadeController.forward());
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
          'Transactions',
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
          IconButton(
            icon: Icon(
              Icons.filter_list_rounded,
              color: ds.colors.iconPrimary,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          // ── Scrollable content ──
          SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: widget.showTokens ? DSSpacing.xl8 : DSSpacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: DSSpacing.xs),

                // ── Balance card (animates in first) ──
                DSSlideFadeIn(
                  duration: DSMotion.comfortable,
                  curve: DSMotion.curveEnter,
                  child: _BalanceCard(ds: ds),
                ),

                const SizedBox(height: DSSpacing.md),

                // ── Filter chips (stagger after card) ──
                DSSlideFadeIn(
                  delay: DSMotion.comfortable,
                  duration: DSMotion.standard,
                  curve: DSMotion.curveEnter,
                  child: _FilterChips(
                    labels: _kFilterLabels,
                    selectedIndex: _selectedFilter,
                    onSelected: _onFilterChanged,
                    ds: ds,
                  ),
                ),

                const SizedBox(height: DSSpacing.md),

                // ── Transaction list ──
                FadeTransition(
                  opacity: _listFadeAnimation,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DSSpacing.md,
                    ),
                    child: DSStaggeredList(
                      key: _listKey,
                      staggerDelay: _staggerDelay,
                      duration: DSMotion.standard,
                      curve: DSMotion.curveEnter,
                      children: _filteredTransactions
                          .map(
                            (txn) => _TransactionRow(
                              transaction: txn,
                              ds: ds,
                            ),
                          )
                          .toList(growable: false),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Token label overlay ──
          if (widget.showTokens)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _TokenLabel(ds: ds),
            ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Balance Card
// ──────────────────────────────────────────────────────────────────────────────

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.ds});

  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: DSSpacing.md),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(DSSpacing.lg),
        decoration: BoxDecoration(
          color: ds.colors.bgActionPrimary,
          borderRadius: DSRadius.xl.circular,
          boxShadow: ds.shadows.shadow400,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Total Spent This Month',
              style: DSTypography.mobile.lineSmallMedium.copyWith(
                color: ds.colors.textActionSecondary,
              ),
            ),
            const SizedBox(height: DSSpacing.xs),
            Text(
              '₹ 48,250',
              style: DSTypography.mobile.headingLarge.copyWith(
                color: ds.colors.textActionPrimary,
              ),
            ),
            const SizedBox(height: DSSpacing.xs2),
            Text(
              '↑ 12% vs last month',
              style: DSTypography.mobile.disclaimerDefault.copyWith(
                color: ds.colors.signalTextNegative,
              ),
            ),
          ],
        ),
      ),
    );
}

// ──────────────────────────────────────────────────────────────────────────────
// Filter Chips
// ──────────────────────────────────────────────────────────────────────────────

class _FilterChips extends StatelessWidget {
  const _FilterChips({
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    required this.ds,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => SizedBox(
      height: DSSpacing.xl3,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: DSSpacing.md),
        itemCount: labels.length,
        separatorBuilder: (_, __) => const SizedBox(width: DSSpacing.xs),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return DSAnimatedPress(
            onTap: () => onSelected(index),
            child: AnimatedContainer(
              duration: DSMotion.quick,
              curve: DSMotion.curveStandard,
              padding: const EdgeInsets.symmetric(
                horizontal: DSSpacing.md,
                vertical: DSSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? ds.colors.bgActionPrimary
                    : ds.colors.bgSecondary,
                borderRadius: DSRadius.full.circular,
                border: isSelected
                    ? null
                    : Border.all(color: ds.colors.borderPrimary),
              ),
              alignment: Alignment.center,
              child: Text(
                labels[index],
                style: DSTypography.mobile.lineSmallMedium.copyWith(
                  color: isSelected
                      ? ds.colors.textActionPrimary
                      : ds.colors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
}

// ──────────────────────────────────────────────────────────────────────────────
// Transaction Row
// ──────────────────────────────────────────────────────────────────────────────

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({
    required this.transaction,
    required this.ds,
  });

  final _Transaction transaction;
  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) {
    final isCredit = transaction.type == _TransactionType.credit;
    final amountColor =
        isCredit ? ds.colors.signalTextPositive : ds.colors.signalTextNegative;
    final amountPrefix = isCredit ? '+' : '-';
    final circleBg = isCredit
        ? ds.colors.signalBgPositivePrimary
        : ds.colors.signalBgNegativePrimary;

    return DSAnimatedPress(
      onTap: () => _showTransactionDetail(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: DSSpacing.xs),
        child: Row(
          children: [
            // Colored circle + emoji
            Container(
              width: DSSpacing.xl3,
              height: DSSpacing.xl3,
              decoration: BoxDecoration(
                color: circleBg,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                transaction.emoji,
                style: const TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(width: DSSpacing.sm),

            // Merchant + date
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction.merchant,
                    style: DSTypography.mobile.lineSmallBold.copyWith(
                      color: ds.colors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: DSSpacing.pxpx),
                  Text(
                    transaction.date,
                    style: DSTypography.mobile.disclaimerDefault.copyWith(
                      color: ds.colors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),

            // Amount
            Text(
              '$amountPrefix${transaction.amount}',
              style: DSTypography.mobile.lineSmallBold.copyWith(
                color: amountColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTransactionDetail(BuildContext context) {
    final ds = context.ds;
    final isCredit = transaction.type == _TransactionType.credit;
    final amountColor =
        isCredit ? ds.colors.signalTextPositive : ds.colors.signalTextNegative;
    final amountPrefix = isCredit ? '+' : '-';

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: ds.colors.bgPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(DSRadius.xl3),
          topRight: Radius.circular(DSRadius.xl3),
        ),
      ),
      transitionAnimationController: AnimationController(
        duration: DSMotion.modalEnterDuration,
        reverseDuration: DSMotion.pageExitDuration,
        vsync: Navigator.of(context),
      ),
      builder: (context) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(DSSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle
                Container(
                  width: DSSpacing.xl2,
                  height: DSSpacing.xs2,
                  decoration: BoxDecoration(
                    color: ds.colors.bgTertiary,
                    borderRadius: DSRadius.full.circular,
                  ),
                ),
                const SizedBox(height: DSSpacing.xl),

                // Emoji + Merchant
                DSFadeIn(
                  duration: DSMotion.standard,
                  curve: DSMotion.curveEnter,
                  child: Text(
                    transaction.emoji,
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
                const SizedBox(height: DSSpacing.sm),
                Text(
                  transaction.merchant,
                  style: DSTypography.mobile.headingSmall.copyWith(
                    color: ds.colors.textPrimary,
                  ),
                ),
                const SizedBox(height: DSSpacing.xs2),
                Text(
                  transaction.date,
                  style: DSTypography.mobile.lineSmallRegular.copyWith(
                    color: ds.colors.textTertiary,
                  ),
                ),
                const SizedBox(height: DSSpacing.lg),

                // Amount
                Text(
                  '$amountPrefix${transaction.amount}',
                  style: DSTypography.mobile.headingLarge.copyWith(
                    color: amountColor,
                  ),
                ),
                const SizedBox(height: DSSpacing.xl),

                // Details
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(DSSpacing.md),
                  decoration: BoxDecoration(
                    color: ds.colors.bgSecondary,
                    borderRadius: DSRadius.xl.circular,
                  ),
                  child: Column(
                    children: [
                      _DetailRow(
                        label: 'Category',
                        value: transaction.category,
                        ds: ds,
                      ),
                      const SizedBox(height: DSSpacing.sm),
                      _DetailRow(
                        label: 'Merchant',
                        value: transaction.merchant,
                        ds: ds,
                      ),
                      if (transaction.upiRef != null) ...[
                        const SizedBox(height: DSSpacing.sm),
                        _DetailRow(
                          label: 'Reference',
                          value: transaction.upiRef!,
                          ds: ds,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: DSSpacing.md),
              ],
            ),
          ),
        ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Detail Row (used in bottom sheet)
// ──────────────────────────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  const _DetailRow({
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
        Flexible(
          child: Text(
            value,
            style: DSTypography.mobile.lineSmallMedium.copyWith(
              color: ds.colors.textPrimary,
            ),
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
}

// ──────────────────────────────────────────────────────────────────────────────
// Token Label Overlay
// ──────────────────────────────────────────────────────────────────────────────

class _TokenLabel extends StatelessWidget {
  const _TokenLabel({required this.ds});

  final DSThemeExtension ds;

  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: DSSpacing.md,
        vertical: DSSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.bgActionPrimary,
        boxShadow: ds.shadows.shadow500,
      ),
      child: SafeArea(
        top: false,
        child: Text(
          'DSStaggeredList · 80ms stagger · DSMotion.enter',
          style: DSTypography.mobile.disclaimerDefault.copyWith(
            color: ds.colors.textActionPrimary,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
}
