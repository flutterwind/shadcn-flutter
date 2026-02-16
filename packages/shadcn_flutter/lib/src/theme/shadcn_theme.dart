import 'package:flutter/material.dart';

@immutable
class ShadcnThemeData {
  final Color background;
  final Color foreground;
  final Color card;
  final Color cardForeground;
  final Color primary;
  final Color primaryForeground;
  final Color secondary;
  final Color secondaryForeground;
  final Color muted;
  final Color mutedForeground;
  final Color accent;
  final Color accentForeground;
  final Color destructive;
  final Color destructiveForeground;
  final Color border;
  final Color input;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double spacingUnit;

  const ShadcnThemeData({
    required this.background,
    required this.foreground,
    required this.card,
    required this.cardForeground,
    required this.primary,
    required this.primaryForeground,
    required this.secondary,
    required this.secondaryForeground,
    required this.muted,
    required this.mutedForeground,
    required this.accent,
    required this.accentForeground,
    required this.destructive,
    required this.destructiveForeground,
    required this.border,
    required this.input,
    this.radiusSm = 8,
    this.radiusMd = 10,
    this.radiusLg = 12,
    this.spacingUnit = 4,
  });

  factory ShadcnThemeData.light() {
    return const ShadcnThemeData(
      background: Color(0xFFFFFFFF),
      foreground: Color(0xFF09090B),
      card: Color(0xFFFFFFFF),
      cardForeground: Color(0xFF09090B),
      primary: Color(0xFF18181B),
      primaryForeground: Color(0xFFFAFAFA),
      secondary: Color(0xFFF4F4F5),
      secondaryForeground: Color(0xFF18181B),
      muted: Color(0xFFF4F4F5),
      mutedForeground: Color(0xFF71717A),
      accent: Color(0xFFF4F4F5),
      accentForeground: Color(0xFF18181B),
      destructive: Color(0xFFDC2626),
      destructiveForeground: Color(0xFFFAFAFA),
      border: Color(0xFFE4E4E7),
      input: Color(0xFFE4E4E7),
    );
  }

  factory ShadcnThemeData.dark() {
    return const ShadcnThemeData(
      background: Color(0xFF09090B),
      foreground: Color(0xFFFAFAFA),
      card: Color(0xFF09090B),
      cardForeground: Color(0xFFFAFAFA),
      primary: Color(0xFFFAFAFA),
      primaryForeground: Color(0xFF18181B),
      secondary: Color(0xFF27272A),
      secondaryForeground: Color(0xFFFAFAFA),
      muted: Color(0xFF27272A),
      mutedForeground: Color(0xFFA1A1AA),
      accent: Color(0xFF27272A),
      accentForeground: Color(0xFFFAFAFA),
      destructive: Color(0xFF7F1D1D),
      destructiveForeground: Color(0xFFFAFAFA),
      border: Color(0xFF27272A),
      input: Color(0xFF27272A),
    );
  }
}

class ShadcnTheme extends InheritedWidget {
  final ShadcnThemeData data;

  const ShadcnTheme({super.key, required this.data, required super.child});

  static ShadcnThemeData of(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<ShadcnTheme>();
    if (inherited != null) return inherited.data;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? ShadcnThemeData.dark() : ShadcnThemeData.light();
  }

  @override
  bool updateShouldNotify(covariant ShadcnTheme oldWidget) {
    return oldWidget.data != data;
  }
}
