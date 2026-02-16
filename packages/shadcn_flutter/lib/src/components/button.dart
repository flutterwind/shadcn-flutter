import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/plugin/install.dart';
import 'package:shadcn_flutter/src/components/button_group.dart';

class ShadcnButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final String variant;
  final String size;
  final String? className;
  final bool invalid;

  const ShadcnButton({
    super.key,
    this.onPressed,
    required this.child,
    this.variant = 'default',
    this.size = 'default',
    this.className,
    this.invalid = false,
  });

  static void _noop() {}

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    installShadcnFlutter();

    final groupScope = ButtonGroupScope.of(context);
    String groupClasses = '';

    if (groupScope != null) {
      if (groupScope.isHorizontal) {
        if (!groupScope.isFirst) groupClasses += ' rounded-l-none border-l-0';
        if (!groupScope.isLast) groupClasses += ' rounded-r-none';
      } else {
        if (!groupScope.isFirst) groupClasses += ' rounded-t-none border-t-0';
        if (!groupScope.isLast) groupClasses += ' rounded-b-none';
      }
    }

    final variantClasses = switch (variant) {
      'destructive' =>
        'bg-destructive text-destructive-foreground hover:bg-destructive/90 focus-visible:ring-destructive/20 dark:focus-visible:ring-destructive/40 dark:bg-destructive/60',
      'outline' =>
        'border border-input shadow-xs bg-background hover:bg-accent hover:text-accent-foreground dark:bg-input/30 dark:border-input dark:hover:bg-input/50',
      'secondary' =>
        'bg-secondary text-secondary-foreground hover:bg-secondary/80',
      'ghost' =>
        'hover:bg-accent hover:text-accent-foreground dark:hover:bg-accent/50',
      'link' => 'text-primary underline-offset-4 hover:underline',
      _ => 'bg-primary text-primary-foreground hover:bg-primary/90',
    };

    final sizeClasses = switch (size) {
      'xs' => 'h-6 gap-1 rounded-md px-2 text-xs',
      'sm' => 'h-8 rounded-md gap-1.5 px-3',
      'lg' => 'h-10 rounded-md px-8',
      'icon' => 'size-9',
      'icon-xs' => 'size-6 rounded-md',
      'icon-sm' => 'size-8',
      'icon-lg' => 'size-10',
      _ => 'h-9 px-4 py-2',
    };

    final resolvedClasses = mergeClasses([
      'inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md text-sm font-medium disabled:pointer-events-none disabled:opacity-50 shrink-0 outline-none focus-visible:border-ring focus-visible:ring-ring/50 focus-visible:ring-[3px] aria-invalid:ring-destructive/20 dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive',
      variantClasses,
      sizeClasses,
      groupClasses,
      className,
    ]);

    double iconSize = 16.0; // size-4 by default
    if (size == 'xs' || size == 'icon-xs') {
      iconSize = 12.0; // size-3
    }

    return SizedBox(
          child: Center(
            widthFactor: 1.0,
            heightFactor: 1.0,
            child: IconTheme(
              data: IconThemeData(
                size: iconSize,
                color: null,
              ),
              child: child,
            ),
          ),
        )
        .className(resolvedClasses, invalid: invalid)
        .withGestures(onTap: onPressed);
  }
}
