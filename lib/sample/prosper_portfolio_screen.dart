import 'package:flutter/material.dart';

import 'package:prosper_design_system/design_system/design_system.dart';

class ProsperPortfolioScreen extends StatelessWidget {
  const ProsperPortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Scaffold(
      backgroundColor: colors.bgSecondary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: DSEdgeInsets.page,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Portfolio',
                style: typography.headingLarge.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              SizedBox(height: DS.space.xs),
              Text(
                'Track your growth across mutual funds',
                style: typography.paraDefaultRegular.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              SizedBox(height: DS.space.xl),
              _PortfolioValueCard(
                totalValue: 'Rs 18,45,920',
                changeValue: '+Rs 23,710 (1.30%)',
              ),
              SizedBox(height: DS.space.md),
              _AllocationCard(),
              SizedBox(height: DS.space.md),
              _HoldingsCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PortfolioValueCard extends StatelessWidget {
  const _PortfolioValueCard({
    required this.totalValue,
    required this.changeValue,
  });

  final String totalValue;
  final String changeValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.card,
      decoration: BoxDecoration(
        color: colors.bgPrimary,
        borderRadius: DSBorderRadius.xl,
        border: Border.all(color: colors.borderPrimary),
        boxShadow: context.ds.shadows.shadow200,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Current value',
            style: typography.paraSmallRegular.copyWith(
              color: colors.textSecondary,
            ),
          ),
          SizedBox(height: DS.space.xs),
          Text(
            totalValue,
            style: typography.numberLarge.copyWith(color: colors.textPrimary),
          ),
          SizedBox(height: DS.space.sm),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: DS.space.xs,
                  vertical: DS.space.xs2,
                ),
                decoration: BoxDecoration(
                  color: colors.signalBgPositivePrimary,
                  borderRadius: DSBorderRadius.full,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DSIcon(
                      DSIcons.arrowRight,
                      size: DSIconSize.small,
                      color: colors.signalTextPositive,
                    ),
                    SizedBox(width: DS.space.xs2),
                    Text(
                      'Today',
                      style: typography.disclaimerDefault.copyWith(
                        color: colors.signalTextPositive,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: DS.space.sm),
              Text(
                changeValue,
                style: typography.lineDefaultMedium.copyWith(
                  color: colors.signalTextPositive,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AllocationCard extends StatelessWidget {
  const _AllocationCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    final allocations = <_AllocationItem>[
      const _AllocationItem(
        title: 'Direct Mutual Funds',
        ratio: 0.62,
        value: 'Rs 11,44,470',
        palette: DSChartColorPalette.blue,
      ),
      const _AllocationItem(
        title: 'Regular Mutual Funds',
        ratio: 0.38,
        value: 'Rs 7,01,450',
        palette: DSChartColorPalette.green,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.card,
      decoration: BoxDecoration(
        color: colors.bgPrimary,
        borderRadius: DSBorderRadius.xl,
        border: Border.all(color: colors.borderPrimary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Allocation',
            style: typography.lineLargeBold.copyWith(color: colors.textPrimary),
          ),
          SizedBox(height: DS.space.md),
          ...allocations.map((item) => _AllocationRow(item: item)),
        ],
      ),
    );
  }
}

class _AllocationRow extends StatelessWidget {
  const _AllocationRow({required this.item});

  final _AllocationItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;
    final chartColor = colors.chartPalette(item.palette).first;

    return Padding(
      padding: EdgeInsets.only(bottom: DS.space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: DS.space.xs,
                height: DS.space.xs,
                decoration: BoxDecoration(
                  color: chartColor,
                  borderRadius: DSBorderRadius.full,
                ),
              ),
              SizedBox(width: DS.space.xs),
              Expanded(
                child: Text(
                  item.title,
                  style: typography.paraDefaultRegular.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
              Text(
                item.value,
                style: typography.lineDefaultMedium.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: DS.space.xs),
          ClipRRect(
            borderRadius: DSBorderRadius.full,
            child: LinearProgressIndicator(
              minHeight: DS.space.xs2,
              value: item.ratio,
              backgroundColor: colors.bgTertiary,
              valueColor: AlwaysStoppedAnimation<Color>(chartColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _HoldingsCard extends StatelessWidget {
  const _HoldingsCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    final holdings = <_HoldingItem>[
      const _HoldingItem(
        name: 'Axis Bluechip Fund',
        amount: 'Rs 4,85,000',
        oneYearReturn: '+14.2%',
        isPositive: true,
      ),
      const _HoldingItem(
        name: 'Mirae Asset Large Cap',
        amount: 'Rs 3,42,700',
        oneYearReturn: '+11.6%',
        isPositive: true,
      ),
      const _HoldingItem(
        name: 'Parag Parikh Flexi Cap',
        amount: 'Rs 2,18,240',
        oneYearReturn: '-2.1%',
        isPositive: false,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.card,
      decoration: BoxDecoration(
        color: colors.bgPrimary,
        borderRadius: DSBorderRadius.xl,
        border: Border.all(color: colors.borderPrimary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Top Holdings',
                style: typography.lineLargeBold.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: Text(
                  'View all',
                  style: typography.paraSmallMedium.copyWith(
                    color: colors.textActionPrimary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: DS.space.xs),
          ...holdings.map((item) => _HoldingRow(item: item)),
        ],
      ),
    );
  }
}

class _HoldingRow extends StatelessWidget {
  const _HoldingRow({required this.item});

  final _HoldingItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    final returnColor = item.isPositive
        ? colors.signalTextPositive
        : colors.signalTextNegative;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: DS.space.sm),
      child: Row(
        children: [
          Container(
            width: DS.space.xl2,
            height: DS.space.xl2,
            decoration: BoxDecoration(
              color: colors.bgSecondary,
              borderRadius: DSBorderRadius.xl,
            ),
            child: Center(
              child: DSIcon(
                DSIcons.chart,
                size: DSIconSize.medium,
                color: colors.iconPrimary,
              ),
            ),
          ),
          SizedBox(width: DS.space.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: typography.lineDefaultMedium.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                SizedBox(height: DS.space.xs2),
                Text(
                  item.amount,
                  style: typography.paraSmallRegular.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            item.oneYearReturn,
            style: typography.paraDefaultBold.copyWith(color: returnColor),
          ),
        ],
      ),
    );
  }
}

class _AllocationItem {
  const _AllocationItem({
    required this.title,
    required this.ratio,
    required this.value,
    required this.palette,
  });

  final String title;
  final double ratio;
  final String value;
  final DSChartColorPalette palette;
}

class _HoldingItem {
  const _HoldingItem({
    required this.name,
    required this.amount,
    required this.oneYearReturn,
    required this.isPositive,
  });

  final String name;
  final String amount;
  final String oneYearReturn;
  final bool isPositive;
}
