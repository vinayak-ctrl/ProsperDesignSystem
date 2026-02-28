import 'package:flutter/material.dart';

import 'package:prosper_design_system/design_system/design_system.dart';

import 'demo/motion_demo/motion_playground.dart';

void main() {
  runApp(const ProsperApp());
}

class ProsperApp extends StatelessWidget {
  const ProsperApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Motion Playground',
        theme: DS.theme.light,
        darkTheme: DS.theme.dark,
        themeMode: ThemeMode.dark,
        home: const MotionPlayground(),
      );
}
