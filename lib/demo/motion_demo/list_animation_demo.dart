import 'package:flutter/material.dart';
import 'package:prosper_design_system/design_system/design_system.dart';

/// Demonstrates [DSStaggeredList] with real list items.
///
/// Includes a button to re-trigger the entrance animation.
class ListAnimationDemo extends StatefulWidget {
  const ListAnimationDemo({super.key});

  @override
  State<ListAnimationDemo> createState() => _ListAnimationDemoState();
}

class _ListAnimationDemoState extends State<ListAnimationDemo> {
  final GlobalKey<DSStaggeredListState> _listKey =
      GlobalKey<DSStaggeredListState>();

  static const _items = <_ListItemData>[
    _ListItemData(title: 'Portfolio Overview', subtitle: 'Track your investments'),
    _ListItemData(title: 'Mutual Funds', subtitle: '12 active SIPs'),
    _ListItemData(title: 'Fixed Deposits', subtitle: '3 deposits maturing soon'),
    _ListItemData(title: 'Gold', subtitle: 'Digital & sovereign gold bonds'),
    _ListItemData(title: 'Stocks', subtitle: '24 holdings across sectors'),
    _ListItemData(title: 'Insurance', subtitle: '2 active policies'),
    _ListItemData(title: 'Tax Saving', subtitle: 'ELSS & 80C investments'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      appBar: AppBar(
        backgroundColor: colors.bgPrimary,
        title: Text(
          'List Animations',
          style: typography.headingSmall.copyWith(color: colors.textPrimary),
        ),
        iconTheme: IconThemeData(color: colors.iconPrimary),
      ),
      body: Column(
        children: [
          Padding(
            padding: DSEdgeInsets.symmetric(
              horizontal: DS.space.lg,
              vertical: DS.space.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Staggered entrance (60ms delay per item)',
                    style: typography.lineSmallRegular.copyWith(
                      color: colors.textTertiary,
                    ),
                  ),
                ),
                DSAnimatedPress(
                  onTap: () => _listKey.currentState?.replay(),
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
                      'Replay',
                      style: typography.lineSmallBold.copyWith(
                        color: colors.textActionPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg),
              child: DSStaggeredList(
                key: _listKey,
                children: [
                  for (final item in _items)
                    Padding(
                      padding: EdgeInsets.only(bottom: DS.space.sm),
                      child: _ListCard(data: item),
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

class _ListCard extends StatelessWidget {
  const _ListCard({required this.data});

  final _ListItemData data;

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
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colors.bgTertiary,
              borderRadius: DSBorderRadius.xl,
            ),
            child: Icon(
              Icons.account_balance_wallet_outlined,
              size: 20,
              color: colors.iconPrimary,
            ),
          ),
          SizedBox(width: DS.space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: typography.lineDefaultMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                SizedBox(height: DS.space.xs2),
                Text(
                  data.subtitle,
                  style: typography.lineSmallRegular.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: colors.iconPrimary,
          ),
        ],
      ),
    );
  }
}

class _ListItemData {
  const _ListItemData({required this.title, required this.subtitle});

  final String title;
  final String subtitle;
}
