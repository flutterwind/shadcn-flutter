import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/plugin/install.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnFlutterApp extends StatelessWidget {
  final Widget home;
  final String title;
  final ThemeMode themeMode;
  final ShadcnThemeData? lightTheme;
  final ShadcnThemeData? darkTheme;
  final bool showDevTools;
  final Widget? loadingWidget;
  final VoidCallback? onInitComplete;

  const ShadcnFlutterApp({
    super.key,
    required this.home,
    this.title = 'shadcn_flutter app',
    this.themeMode = ThemeMode.system,
    this.lightTheme,
    this.darkTheme,
    this.showDevTools = false,
    this.loadingWidget,
    this.onInitComplete,
  });

  @override
  Widget build(BuildContext context) {
    installShadcnFlutter();
    final light = lightTheme ?? ShadcnThemeData.light();
    final dark = darkTheme ?? ShadcnThemeData.dark();
    return FlutterWind(
      title: title,
      showDevTools: showDevTools,
      themeMode: themeMode,
      loadingWidget: loadingWidget,
      onInitComplete: onInitComplete,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: light.background,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: dark.background,
      ),
      home: Builder(
        builder: (ctx) {
          final isDark = Theme.of(ctx).brightness == Brightness.dark;
          return ShadcnTheme(data: isDark ? dark : light, child: home);
        },
      ),
    );
  }
}
