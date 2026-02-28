import 'package:flutter/animation.dart';

/// Design System Motion Tokens
///
/// Provides motion tokens for consistent animation timing and easing
/// across the entire design system. All widgets should reference these
/// tokens instead of hardcoding durations or curves.
///
/// Usage:
/// ```dart
/// AnimationController(
///   duration: DSMotion.standard,
///   vsync: this,
/// )..forward();
///
/// CurvedAnimation(
///   parent: controller,
///   curve: DSMotion.curveEnter,
/// );
///
/// // Semantic helpers
/// AnimationController(
///   duration: DSMotion.pageEnterDuration,
///   vsync: this,
/// );
/// ```
class DSMotion {
  DSMotion._();

  // ===== DURATIONS =====

  /// 80ms — Micro feedback, icon swap, checkbox toggle
  static const Duration instant = Duration(milliseconds: 80);

  /// 150ms — Button press, toggle switch, small state changes
  static const Duration quick = Duration(milliseconds: 150);

  /// 300ms — Default for most UI transitions
  static const Duration standard = Duration(milliseconds: 300);

  /// 400ms — Modals, cards expanding, bottom sheets
  static const Duration comfortable = Duration(milliseconds: 400);

  /// 600ms — Hero transitions, onboarding, page-level animations
  static const Duration expressive = Duration(milliseconds: 600);

  // ===== CURVES =====

  /// Standard easing — most UI motion (ease in + ease out)
  static const Curve curveStandard = Curves.easeInOut;

  /// Enter easing — elements entering the screen (decelerate)
  static const Curve curveEnter = Curves.easeOut;

  /// Exit easing — elements leaving the screen (accelerate)
  static const Curve curveExit = Curves.easeIn;

  /// Emphasized easing — Material 3 emphasized curve for prominent motion
  static const Curve curveEmphasized = Cubic(0.2, 0, 0, 1);

  /// Spring easing — playful / expressive moments (elastic overshoot)
  static const Curve curveSpring = Curves.elasticOut;

  /// Linear easing — progress bars, loaders, indeterminate indicators
  static const Curve curveLinear = Curves.linear;

  // ===== NAMED TRANSITIONS (semantic helpers) =====

  // -- Page Enter --

  /// Duration for page enter transitions
  static const Duration pageEnterDuration = standard;

  /// Curve for page enter transitions
  static const Curve pageEnterCurve = curveEnter;

  // -- Page Exit --

  /// Duration for page exit transitions
  static const Duration pageExitDuration = quick;

  /// Curve for page exit transitions
  static const Curve pageExitCurve = curveExit;

  // -- Modal Enter --

  /// Duration for modal enter transitions
  static const Duration modalEnterDuration = comfortable;

  /// Curve for modal enter transitions
  static const Curve modalEnterCurve = curveEmphasized;

  // -- List Item --

  /// Duration for list item entrance animations
  static const Duration listItemDuration = standard;

  /// Curve for list item entrance animations
  static const Curve listItemCurve = curveEnter;

  // -- Button Feedback --

  /// Duration for button press feedback
  static const Duration buttonFeedbackDuration = quick;

  /// Curve for button press feedback
  static const Curve buttonFeedbackCurve = curveStandard;

  // -- Fade In --

  /// Duration for fade-in animations
  static const Duration fadeInDuration = standard;

  /// Curve for fade-in animations
  static const Curve fadeInCurve = curveEnter;

  // ===== STAGGER =====

  /// Default stagger delay between list items (60ms)
  static const Duration staggerDelay = Duration(milliseconds: 60);
}
