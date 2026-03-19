import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'app.dart';

void main() {
  runApp(const CryptoToolApp());
}

class CryptoToolApp extends StatefulWidget {
  const CryptoToolApp({super.key});

  @override
  State<CryptoToolApp> createState() => _CryptoToolAppState();
}

class _CryptoToolAppState extends State<CryptoToolApp> {
  bool _darkMode = true;

  void toggleTheme() => setState(() => _darkMode = !_darkMode);

  @override
  Widget build(BuildContext context) {
    final theme = _darkMode
        ? FThemes.zinc.dark.desktop
        : FThemes.zinc.light.desktop;

    return MaterialApp(
      title: 'Crypto Tool',
      debugShowCheckedModeBanner: false,
      theme: theme.toApproximateMaterialTheme(),
      builder: (_, child) => FTheme(
        data: theme,
        child: FToaster(
          child: FTooltipGroup(
            child: child!,
          ),
        ),
      ),
      home: App(
        isDark: _darkMode,
        onToggleTheme: toggleTheme,
      ),
    );
  }
}
