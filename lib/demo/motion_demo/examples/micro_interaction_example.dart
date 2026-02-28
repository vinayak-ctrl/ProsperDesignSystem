import 'dart:async';

import 'package:flutter/material.dart';

import '../../../design_system/motion/ds_animated_press.dart';
import '../../../design_system/motion/ds_slide_fade_in.dart';
import '../../../design_system/radius/ds_radius.dart';
import '../../../design_system/spacing/ds_spacing.dart';
import '../../../design_system/theme/ds_theme_extension.dart';
import '../../../design_system/tokens/ds_motion.dart';
import '../../../design_system/typography/ds_typography.dart';

/// Pay & Transfer screen showcasing press interactions using DSAnimatedPress.
///
/// Demonstrates:
/// - UPI Balance Row with slide-in entrance (DSMotion.pageEnter)
/// - Quick Actions grid with varied scaleDown values
/// - Send to Recent horizontal scroll with avatar press
/// - Press Intensity Demo comparing soft / medium / hard scale
/// - Toast notification using DSMotion.curveSpring
class MicroInteractionExample extends StatefulWidget {
  const MicroInteractionExample({super.key, this.showTokens = false});

  final bool showTokens;

  @override
  State<MicroInteractionExample> createState() =>
      _MicroInteractionExampleState();
}

class _MicroInteractionExampleState extends State<MicroInteractionExample> {
  OverlayEntry? _toastEntry;
  Timer? _toastTimer;

  // ── Quick Actions data ──────────────────────────────────────────────
  static const _quickActions = <_QuickAction>[
    _QuickAction('Send Money', Icons.send_rounded, Color(0xFF2563EB), 0.92),
    _QuickAction(
      'Request',
      Icons.call_received_rounded,
      Color(0xFF16A34A),
      0.94,
    ),
    _QuickAction(
      'Pay Bills',
      Icons.receipt_long_rounded,
      Color(0xFFEA580C),
      0.93,
    ),
    _QuickAction(
      'Mobile Recharge',
      Icons.phone_android_rounded,
      Color(0xFF9333EA),
      0.95,
    ),
    _QuickAction(
      'Investments',
      Icons.trending_up_rounded,
      Color(0xFF0D9488),
      0.96,
    ),
    _QuickAction(
      'Split Bill',
      Icons.call_split_rounded,
      Color(0xFFEC4899),
      0.94,
    ),
  ];

  // ── Recent contacts data ────────────────────────────────────────────
  static const _recentContacts = <_RecentContact>[
    _RecentContact('PR', 'Priya', Color(0xFF2563EB)),
    _RecentContact('RA', 'Rahul', Color(0xFF16A34A)),
    _RecentContact('MO', 'Mom', Color(0xFFEA580C)),
    _RecentContact('AM', 'Amit', Color(0xFF9333EA)),
    _RecentContact('OF', 'Office', Color(0xFF0D9488)),
  ];

  // ── Toast ───────────────────────────────────────────────────────────
  void _showToast(String label) {
    _dismissToast();

    final overlay = Overlay.of(context);
    _toastEntry = OverlayEntry(
      builder: (_) => _ToastWidget(
        label: label,
        onDismiss: _dismissToast,
      ),
    );
    overlay.insert(_toastEntry!);

    _toastTimer = Timer(const Duration(milliseconds: 1500), _dismissToast);
  }

  void _dismissToast() {
    _toastTimer?.cancel();
    _toastTimer = null;
    _toastEntry?.remove();
    _toastEntry = null;
  }

  @override
  void dispose() {
    _dismissToast();
    super.dispose();
  }

  // ── Build ───────────────────────────────────────────────────────────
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
          'Pay & Transfer',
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
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: DSSpacing.xl3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── UPI Balance Row ──────────────────────────────────────
            DSSlideFadeIn(
              fromDirection: DSSlideDirection.left,
              duration: DSMotion.pageEnterDuration,
              curve: DSMotion.pageEnterCurve,
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: DSSpacing.md,
                  vertical: DSSpacing.sm,
                ),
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
                    Icon(
                      Icons.account_balance_wallet_rounded,
                      size: 20,
                      color: ds.colors.textSecondary,
                    ),
                    const SizedBox(width: DSSpacing.xs),
                    Text(
                      'UPI Balance',
                      style: DSTypography.mobile.lineSmallMedium.copyWith(
                        color: ds.colors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '₹ 12,400',
                      style: DSTypography.mobile.lineDefaultBold.copyWith(
                        color: ds.colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: DSSpacing.lg),

            // ── Section 1 — Quick Actions ────────────────────────────
            _sectionHeader(ds, 'Quick Actions'),
            const SizedBox(height: DSSpacing.sm),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: DSSpacing.md),
              child: GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: DSSpacing.md,
                crossAxisSpacing: DSSpacing.md,
                childAspectRatio: 0.9,
                children: [
                  for (final action in _quickActions)
                    _QuickActionTile(
                      action: action,
                      onTap: () => _showToast('Opening ${action.label}...'),
                    ),
                ],
              ),
            ),

            const SizedBox(height: DSSpacing.xl),

            // ── Section 2 — Send to Recent ───────────────────────────
            _sectionHeader(ds, 'Send to Recent'),
            const SizedBox(height: DSSpacing.sm),
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: DSSpacing.md),
                itemCount: _recentContacts.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: DSSpacing.md),
                itemBuilder: (_, index) {
                  final contact = _recentContacts[index];
                  return DSSlideFadeIn(
                    fromDirection: DSSlideDirection.right,
                    delay: DSMotion.staggerDelay * index,
                    child: _RecentContactTile(
                      contact: contact,
                      onTap: () =>
                          _showToast('Opening ${contact.name}...'),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: DSSpacing.xl),

            // ── Section 3 — Press Intensity Demo ─────────────────────
            _sectionHeader(ds, 'Press Intensity Demo'),
            const SizedBox(height: DSSpacing.sm),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: DSSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: _IntensityTile(
                      label: 'Soft',
                      scaleDown: 0.97,
                      color: Color(0xFF2563EB),
                    ),
                  ),
                  SizedBox(width: DSSpacing.sm),
                  Expanded(
                    child: _IntensityTile(
                      label: 'Medium',
                      scaleDown: 0.93,
                      color: Color(0xFFEA580C),
                    ),
                  ),
                  SizedBox(width: DSSpacing.sm),
                  Expanded(
                    child: _IntensityTile(
                      label: 'Hard',
                      scaleDown: 0.88,
                      color: Color(0xFFEC4899),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(DSThemeExtension ds, String title) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: DSSpacing.md),
        child: Text(
          title,
          style: DSTypography.mobile.lineSmallBold.copyWith(
            color: ds.colors.textSecondary,
          ),
        ),
      );
}

// ═══════════════════════════════════════════════════════════════════════
// Data models
// ═══════════════════════════════════════════════════════════════════════

class _QuickAction {
  const _QuickAction(this.label, this.icon, this.color, this.scaleDown);
  final String label;
  final IconData icon;
  final Color color;
  final double scaleDown;
}

class _RecentContact {
  const _RecentContact(this.initials, this.name, this.color);
  final String initials;
  final String name;
  final Color color;
}

// ═══════════════════════════════════════════════════════════════════════
// Quick Action Tile
// ═══════════════════════════════════════════════════════════════════════

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({required this.action, required this.onTap});
  final _QuickAction action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return DSAnimatedPress(
      scaleDown: action.scaleDown,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: action.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(DSSpacing.sm),
            ),
            child: Icon(action.icon, color: action.color, size: 28),
          ),
          const SizedBox(height: DSSpacing.xs),
          Text(
            action.label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: DSTypography.mobile.disclaimerDefault.copyWith(
              color: ds.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// Recent Contact Tile
// ═══════════════════════════════════════════════════════════════════════

class _RecentContactTile extends StatelessWidget {
  const _RecentContactTile({required this.contact, required this.onTap});
  final _RecentContact contact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return DSAnimatedPress(
      scaleDown: 0.90,
      onTap: onTap,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: contact.color,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                contact.initials,
                style: DSTypography.mobile.lineDefaultBold.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: DSSpacing.xs2),
            Text(
              contact.name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DSTypography.mobile.disclaimerDefault.copyWith(
                color: ds.colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// Intensity Tile
// ═══════════════════════════════════════════════════════════════════════

class _IntensityTile extends StatelessWidget {
  const _IntensityTile({
    required this.label,
    required this.scaleDown,
    required this.color,
  });
  final String label;
  final double scaleDown;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return DSAnimatedPress(
      scaleDown: scaleDown,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: DSBorderRadius.xl,
              border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: DSTypography.mobile.lineSmallBold.copyWith(
                color: color,
              ),
            ),
            const SizedBox(height: DSSpacing.xs2),
            Text(
              scaleDown.toStringAsFixed(2),
              style: DSTypography.mobile.disclaimerDefault.copyWith(
                color: ds.colors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// Toast Widget (overlay)
// ═══════════════════════════════════════════════════════════════════════

class _ToastWidget extends StatefulWidget {
  const _ToastWidget({required this.label, required this.onDismiss});
  final String label;
  final VoidCallback onDismiss;

  @override
  State<_ToastWidget> createState() => _ToastWidgetState();
}

class _ToastWidgetState extends State<_ToastWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: DSMotion.comfortable,
      vsync: this,
    );

    final curved = CurvedAnimation(
      parent: _controller,
      curve: DSMotion.curveSpring,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(curved);

    _opacity = CurvedAnimation(
      parent: _controller,
      curve: DSMotion.curveEnter,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;

    return Positioned(
      left: DSSpacing.md,
      right: DSSpacing.md,
      bottom: DSSpacing.xl2,
      child: SlideTransition(
        position: _slide,
        child: FadeTransition(
          opacity: _opacity,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: DSSpacing.md,
                vertical: DSSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: ds.colors.bgActionPrimary,
                borderRadius: DSBorderRadius.xl,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: ds.colors.iconActionPrimary,
                    size: 20,
                  ),
                  const SizedBox(width: DSSpacing.xs),
                  Expanded(
                    child: Text(
                      widget.label,
                      style: DSTypography.mobile.lineSmallMedium.copyWith(
                        color: ds.colors.textActionPrimary,
                      ),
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
