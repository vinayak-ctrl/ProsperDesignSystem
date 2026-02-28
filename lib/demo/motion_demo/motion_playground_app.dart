import 'package:flutter/material.dart';

import '../../design_system/design_system.dart';
import 'motion_playground.dart';

/// Standalone entry point for the Motion Playground.
///
/// Run with:
/// ```bash
/// flutter run -t lib/demo/motion_demo/motion_playground_app.dart
/// ```
void main() {
  runApp(
    MaterialApp(
      title: 'Motion Playground',
      theme: DS.theme.light,
      darkTheme: DS.theme.dark,
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      home: const MotionPlayground(),
    ),
  );
}
