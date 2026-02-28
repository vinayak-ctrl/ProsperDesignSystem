import 'package:flutter/material.dart';

import 'package:prosper_design_system/design_system/design_system.dart';

class LiabilitiesTrackingScreen extends StatelessWidget {
  const LiabilitiesTrackingScreen({super.key});

  static const _scoreArcImage =
      'http://localhost:3845/assets/4672c2be5787dad64cf053079ebe4ea2ed025b20.svg';

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;

    const assets = <_LiabilityGroupItem>[
      _LiabilityGroupItem(
        title: 'Loans',
        subtitle: '2 active loans',
        amount: '₹90.65L',
        icon: DSIcons.moneyWithdrawal,
      ),
      _LiabilityGroupItem(
        title: 'Credit Card',
        subtitle: '3 active cards',
        amount: '₹10.8L',
        icon: DSIcons.creditCard,
      ),
    ];

    const accounts = <_AccountItem>[
      _AccountItem(
        title: 'Personal loan',
        bank: 'HDFC Bank',
        amount: '₹35.1K',
        status: 'XXXX 1234 · Active',
        iconColor: Color(0xFF1769AA),
        isClosed: false,
      ),
      _AccountItem(
        title: 'Personal Loan',
        bank: 'Axis Bank',
        amount: '₹35.1K',
        status: 'XXXX 1234 · Active',
        iconColor: Color(0xFFB01040),
        isClosed: false,
      ),
      _AccountItem(
        title: 'Personal Loan',
        bank: 'Axis Bank',
        amount: '₹35.1K',
        status: 'XXXX 1234 · Active',
        iconColor: Color(0xFFB01040),
        isClosed: false,
      ),
      _AccountItem(
        title: 'Home loan',
        bank: 'ICICI Bank',
        amount: '₹0',
        status: 'XXXX 1234 · Closed',
        iconColor: Color(0xFF7A7D80),
        isClosed: true,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TopNavBar(),
                    _HeaderSection(items: assets),
                    _ScoreSection(scoreArcImage: _scoreArcImage),
                    _AllAccountsSection(items: accounts),
                    _ReportSection(),
                    _FaqSection(),
                    _FeedbackSection(),
                  ],
                ),
              ),
            ),
            Container(
              color: colors.bgPrimary,
              padding: EdgeInsets.only(bottom: DS.space.xs),
              height: 34,
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 136,
                height: 5,
                decoration: BoxDecoration(
                  color: colors.bgActionPrimary,
                  borderRadius: DSBorderRadius.full,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Padding(
      padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg, vertical: DS.space.sm),
      child: Row(
        children: [
          DSIcon(
            DSIcons.arrowLeft,
            size: DSIconSize.defaultSize,
            color: colors.iconPrimary,
          ),
          SizedBox(width: DS.space.xs2),
          Text(
            'Liabilities',
            style: typography.lineDefaultRegular.copyWith(color: colors.textSecondary),
          ),
          const Spacer(),
          Container(
            padding: DSEdgeInsets.symmetric(horizontal: DS.space.xs, vertical: DS.space.xs),
            decoration: BoxDecoration(
              color: colors.bgSecondary,
              borderRadius: DSBorderRadius.full,
            ),
            child: Row(
              children: [
                DSIcon(
                  DSIcons.redo,
                  size: DSIconSize.small,
                  color: colors.iconPrimary,
                ),
                SizedBox(width: DS.space.xs2),
                Text(
                  'Refresh in 21 days',
                  style: typography.lineSmallRegular.copyWith(
                    color: colors.textDisabled,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection({required this.items});

  final List<_LiabilityGroupItem> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg, vertical: DS.space.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total liabilities as of 24 Nov ‘25',
                      style: typography.lineSmallRegular.copyWith(
                        color: colors.textTertiary,
                      ),
                    ),
                    SizedBox(height: DS.space.xs2),
                    Text(
                      '₹10.42L',
                      style: typography.numberDefault.copyWith(color: colors.textPrimary),
                    ),
                  ],
                ),
              ),
              DSIcon(
                DSIcons.eye,
                size: DSIconSize.defaultSize,
                color: colors.iconPrimary.withValues(alpha: 0.7),
              ),
            ],
          ),
        ),
        Padding(
          padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg, vertical: DS.space.md),
          child: Container(
            decoration: BoxDecoration(
              color: colors.bgSecondary,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: colors.borderPrimary),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: colors.bgPrimary,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: colors.borderPrimary),
              ),
              child: Column(
                children: [
                  _LiabilityGroupRow(item: items[0], showBottomBorder: true),
                  _LiabilityGroupRow(item: items[1], showBottomBorder: false),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ScoreSection extends StatelessWidget {
  const _ScoreSection({required this.scoreArcImage});

  final String scoreArcImage;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.symmetric(vertical: DS.space.xl, horizontal: DS.space.lg),
      child: Column(
        children: [
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: typography.headingDefault.copyWith(color: colors.textPrimary),
              children: [
                const TextSpan(text: 'Your credit score is\n'),
                TextSpan(
                  text: 'excellent',
                  style: typography.headingDefault.copyWith(
                    color: colors.signalTextPositive,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: DS.space.lg),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 284,
                height: 190,
                child: Image.network(
                  scoreArcImage,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(
                  '740',
                  style: typography.numberLarge.copyWith(color: colors.textPrimary),
                ),
              ),
            ],
          ),
          SizedBox(height: DS.space.xs),
          SizedBox(
            width: 268,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '300',
                  style: typography.lineDefaultMedium.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
                Text(
                  'Refresh in 21 days',
                  style: typography.disclaimerDefault.copyWith(
                    color: colors.textTertiary,
                    decoration: TextDecoration.underline,
                  ),
                ),
                Text(
                  '900',
                  style: typography.lineDefaultMedium.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: DS.space.sm),
          Text(
            'crif',
            style: typography.disclaimerDefault.copyWith(color: const Color(0xFF0A67FF)),
          ),
        ],
      ),
    );
  }
}

class _AllAccountsSection extends StatelessWidget {
  const _AllAccountsSection({required this.items});

  final List<_AccountItem> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.symmetric(vertical: DS.space.xl2),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.borderPrimary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'All accounts',
                  style: typography.headingSmall.copyWith(color: colors.textPrimary),
                ),
                SizedBox(height: DS.space.xs2),
                Text(
                  '7 active and 4 closed accounts',
                  style: typography.lineDefaultRegular.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: DS.space.lg),
          Padding(
            padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg),
            child: Column(
              children: [
                ...items.map((item) => Padding(
                      padding: EdgeInsets.only(bottom: DS.space.sm),
                      child: _AccountCard(item: item),
                    )),
                SizedBox(height: DS.space.xs2),
                Container(
                  width: double.infinity,
                  padding: DSEdgeInsets.symmetric(
                    horizontal: DS.space.lg,
                    vertical: DS.space.md,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colors.borderSecondary),
                  ),
                  child: Text(
                    'View all 12 accounts →',
                    textAlign: TextAlign.center,
                    style: typography.lineDefaultBold.copyWith(color: colors.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard({required this.item});

  final _AccountItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;
    final titleColor = item.isClosed ? colors.textDisabled : colors.textPrimary;
    final subtitleColor = item.isClosed ? colors.textDisabled : colors.textSecondary;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg, vertical: DS.space.lg),
      decoration: BoxDecoration(
        color: item.isClosed ? colors.bgPrimary : colors.bgSecondary,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.borderPrimary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: item.iconColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Center(
                  child: Icon(Icons.account_balance, size: 16, color: Colors.white),
                ),
              ),
              SizedBox(width: DS.space.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: typography.lineDefaultMedium.copyWith(color: titleColor),
                    ),
                    SizedBox(height: 6),
                    Text(
                      item.bank,
                      style: typography.lineSmallRegular.copyWith(color: subtitleColor),
                    ),
                  ],
                ),
              ),
              Text(
                item.amount,
                style: typography.lineDefaultBold.copyWith(color: titleColor),
              ),
              SizedBox(width: DS.space.xs2),
              DSIcon(
                DSIcons.chevronRight,
                size: DSIconSize.medium,
                color: titleColor,
              ),
            ],
          ),
          SizedBox(height: DS.space.sm),
          Text(
            item.status,
            style: typography.lineSmallRegular.copyWith(color: subtitleColor),
          ),
        ],
      ),
    );
  }
}

class _ReportSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.symmetric(
        horizontal: DS.space.lg,
        vertical: DS.space.xl2,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.borderPrimary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Report an error',
            style: typography.headingSmall.copyWith(color: colors.textPrimary),
          ),
          SizedBox(height: DS.space.xs2),
          Text(
            'Tell us what’s incorrect in your report',
            style: typography.paraDefaultRegular.copyWith(color: colors.textSecondary),
          ),
          SizedBox(height: DS.space.lg),
          Container(
            padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg, vertical: DS.space.md),
            decoration: BoxDecoration(
              color: colors.bgTertiary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Report  →',
              style: typography.lineDefaultBold.copyWith(color: colors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.only(top: DS.space.xl3, bottom: DS.space.lg),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.borderPrimary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg),
            child: Text(
              'Frequently asked questions',
              style: typography.headingSmall.copyWith(color: colors.textPrimary),
            ),
          ),
          _FaqItem(
            title: 'How can I revoke my CRIF consent on Dezerv?',
            answer:
                'You can revoke your consent for Dezerv to access your CRIF report by clicking here. Once you withdraw consent, all your bureau data will be deleted within 24 hours',
            expanded: true,
          ),
          const _FaqItem(title: 'What is total liability on Dezerv?', expanded: false),
          const _FaqItem(title: 'What is a CRIF score?', expanded: false),
          Padding(
            padding: DSEdgeInsets.all(DS.space.lg),
            child: Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFF292929),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                'View all FAQs →',
                style: typography.lineSmallBold.copyWith(color: colors.textPrimary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqItem extends StatelessWidget {
  const _FaqItem({
    required this.title,
    required this.expanded,
    this.answer,
  });

  final String title;
  final String? answer;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.symmetric(horizontal: DS.space.lg, vertical: DS.space.xl),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.borderPrimary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: typography.paraDefaultMedium.copyWith(color: colors.textPrimary),
                ),
              ),
              SizedBox(width: DS.space.xs),
              DSIcon(
                expanded ? DSIcons.chevronUp : DSIcons.chevronDown,
                size: DSIconSize.medium,
                color: colors.iconPrimary,
              ),
            ],
          ),
          if (expanded && answer != null) ...[
            SizedBox(height: DS.space.sm),
            Text(
              answer!,
              style: typography.paraDefaultRegular.copyWith(color: colors.textTertiary),
            ),
          ],
        ],
      ),
    );
  }
}

class _FeedbackSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      width: double.infinity,
      padding: DSEdgeInsets.only(
        left: DS.space.lg,
        right: DS.space.lg,
        top: DS.space.xl3,
        bottom: DS.space.xl4,
      ),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.borderPrimary)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How was your experience?',
            style: typography.lineLargeBold.copyWith(color: colors.textPrimary),
          ),
          SizedBox(height: DS.space.xs2),
          Text(
            'This will help us improve',
            style: typography.lineSmallRegular.copyWith(color: colors.textTertiary),
          ),
          SizedBox(height: DS.space.md),
          Row(
            children: List.generate(5, (index) {
              return Padding(
                padding: EdgeInsets.only(right: index == 4 ? 0 : DS.space.md),
                child: DSIcon(
                  DSIcons.favorite,
                  size: DSIconSize.medium,
                  color: index == 0 ? colors.textDisabled : colors.textTertiary,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _LiabilityGroupRow extends StatelessWidget {
  const _LiabilityGroupRow({required this.item, required this.showBottomBorder});

  final _LiabilityGroupItem item;
  final bool showBottomBorder;

  @override
  Widget build(BuildContext context) {
    final colors = context.ds.colors;
    final typography = context.ds.typography;

    return Container(
      padding: DSEdgeInsets.symmetric(horizontal: DS.space.md, vertical: DS.space.xl),
      decoration: BoxDecoration(
        border: Border(
          bottom: showBottomBorder
              ? BorderSide(color: colors.borderPrimary)
              : BorderSide.none,
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: DSEdgeInsets.symmetric(vertical: DS.space.xs),
            child: DSIcon(
              item.icon,
              size: DSIconSize.defaultSize,
              color: colors.iconPrimary.withValues(alpha: 0.7),
            ),
          ),
          SizedBox(width: DS.space.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: typography.lineDefaultRegular.copyWith(color: colors.textPrimary),
                ),
                SizedBox(height: DS.space.xs2),
                Text(
                  item.subtitle,
                  style: typography.lineSmallRegular.copyWith(color: colors.textTertiary),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Text(
                item.amount,
                style: typography.lineDefaultBold.copyWith(color: colors.textPrimary),
              ),
              SizedBox(width: DS.space.xs2),
              DSIcon(
                DSIcons.chevronRight,
                size: DSIconSize.medium,
                color: colors.iconPrimary.withValues(alpha: 0.7),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LiabilityGroupItem {
  const _LiabilityGroupItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String amount;
  final DSIconData icon;
}

class _AccountItem {
  const _AccountItem({
    required this.title,
    required this.bank,
    required this.amount,
    required this.status,
    required this.iconColor,
    required this.isClosed,
  });

  final String title;
  final String bank;
  final String amount;
  final String status;
  final Color iconColor;
  final bool isClosed;
}
