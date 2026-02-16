import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnBadge extends StatelessWidget {
  final Widget child;
  final String variant;
  final String? className;

  const ShadcnBadge({
    super.key,
    required this.child,
    this.variant = 'default',
    this.className,
  });

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    final theme = ShadcnTheme.of(context);
    final isSecondary = variant == 'secondary';
    final isOutline = variant == 'outline';
    final isDestructive = variant == 'destructive';
    final variantClass = switch (variant) {
      'secondary' => 'bg-zinc-100 text-zinc-900',
      'outline' => 'bg-transparent border border-zinc-200 text-zinc-900',
      'destructive' => 'bg-red-600 text-white',
      _ => 'bg-zinc-900 text-white',
    };
    final mergedClassName = mergeClasses([
      'rounded-md px-2 py-1 text-xs font-semibold',
      variantClass,
      className,
    ]);
    final bgColor = isDestructive
        ? theme.destructive
        : isOutline
        ? Colors.transparent
        : isSecondary
        ? theme.secondary
        : theme.primary;
    final fgColor = isDestructive
        ? theme.destructiveForeground
        : isOutline
        ? theme.foreground
        : isSecondary
        ? theme.secondaryForeground
        : theme.primaryForeground;

    Widget badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(theme.radiusSm),
        border: isOutline ? Border.all(color: theme.border) : null,
      ),
      child: DefaultTextStyle(
        style: TextStyle(
          color: fgColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        child: child,
      ),
    );
    if (mergedClassName.isNotEmpty) {
      badge = badge.className(mergedClassName);
    }
    return badge;
  }
}
