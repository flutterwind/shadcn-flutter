import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';

class ShadcnUtilitiesPlugin {
  static const String _handlerName = 'shadcn_flutter.utilities.v1';

  static void install() {
    registerFlutterWindUtilityHandler(
      FlutterWindClassHandler(name: _handlerName, order: 950, apply: _apply),
    );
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
