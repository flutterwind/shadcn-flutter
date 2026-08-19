import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnUtilitiesPlugin {
  static const String _handlerName = 'shadcn_flutter.utilities.v1';

  static void install() {
    registerFlutterWindUtilityHandler(
      FlutterWindClassHandler(name: _handlerName, order: 950, apply: _apply),
    );
    // Register shadcn semantic color tokens into FlutterWind's TailwindConfig
    // so that classes like text-foreground, bg-background, border-input etc.
    // resolve correctly in both light and dark mode.
    _registerSemanticColors();
  }

  /// Registers the default shadcn/ui semantic color tokens in TailwindConfig
  /// for both light and dark modes. These tokens match the CSS custom properties
  /// used by shadcn/ui (e.g. --background, --foreground, --primary, etc.)
  static void _registerSemanticColors() {
    final light = ShadcnThemeData.light();
    final dark = ShadcnThemeData.dark();

    final lightTokens = _themeToTokens(light);
    final darkTokens = _themeToTokens(dark);

    // Register light as both the default and explicit light set
    TailwindConfig.semanticColors.addAll(lightTokens);
    TailwindConfig.semanticColorsLight.addAll(lightTokens);
    TailwindConfig.semanticColorsDark.addAll(darkTokens);
  }

  static Map<String, Color> _themeToTokens(ShadcnThemeData theme) {
    return {
      'background': theme.background,
      'foreground': theme.foreground,
      'card': theme.card,
      'card-foreground': theme.cardForeground,
      'primary': theme.primary,
      'primary-foreground': theme.primaryForeground,
      'secondary': theme.secondary,
      'secondary-foreground': theme.secondaryForeground,
      'muted': theme.muted,
      'muted-foreground': theme.mutedForeground,
      'accent': theme.accent,
      'accent-foreground': theme.accentForeground,
      'destructive': theme.destructive,
      'destructive-foreground': theme.destructiveForeground,
      'border': theme.border,
      'input': theme.input,
    };
  }

  static void _apply(String cls, dynamic style) {
    switch (cls) {
      case 'shadcn-surface':
        style.backgroundColor = Colors.white;
        style.textColor = const Color(0xFF09090B);
        style.borderRadius = BorderRadius.circular(12);
        style.ringWidth = 1.0;
        style.ringColor = const Color(0xFFE4E4E7);
        break;
      case 'shadcn-muted':
        style.backgroundColor = const Color(0xFFF4F4F5);
        style.textColor = const Color(0xFF52525B);
        style.borderRadius = BorderRadius.circular(8);
        break;
      case 'shadcn-primary':
        style.backgroundColor = const Color(0xFF18181B);
        style.textColor = Colors.white;
        style.fontWeight = FontWeight.w600;
        style.borderRadius = BorderRadius.circular(10);
        break;
      default:
        break;
    }
  }
}
