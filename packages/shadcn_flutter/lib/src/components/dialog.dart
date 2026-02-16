import 'package:flutter/material.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/components/button.dart';
import 'package:shadcn_flutter/src/components/card.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnDialog extends StatelessWidget {
  final Widget title;
  final Widget? description;
  final Widget content;
  final String? confirmLabel;
  final String? cancelLabel;
  final VoidCallback? onConfirm;

  const ShadcnDialog({
    super.key,
    required this.title,
    this.description,
    required this.content,
    this.confirmLabel,
    this.cancelLabel,
    this.onConfirm,
  });

  static Future<void> show(
    BuildContext context, {
    required Widget title,
    Widget? description,
    required Widget content,
    String? confirmLabel,
    String? cancelLabel,
    VoidCallback? onConfirm,
  }) {
    ensureFlutterWind(context);
    final navigator = Navigator.maybeOf(context, rootNavigator: true);
    final dialogContext = navigator?.context ?? context;
    return showDialog<void>(
      context: dialogContext,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      builder: (_) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 16),
            elevation: 0,
            backgroundColor: Colors.transparent,
            child: ShadcnDialog(
              title: title,
              description: description,
              content: content,
              confirmLabel: confirmLabel,
              cancelLabel: cancelLabel,
              onConfirm: onConfirm,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    final theme = ShadcnTheme.of(context);
    return ShadcnCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultTextStyle(
            style:
                (Theme.of(context).textTheme.titleMedium ?? const TextStyle())
                    .copyWith(
                      color: theme.foreground,
                      fontWeight: FontWeight.w600,
                    ),
            child: title,
          ),
          if (description != null) ...[
            const SizedBox(height: 8),
            DefaultTextStyle(
              style:
                  (Theme.of(context).textTheme.bodyMedium ?? const TextStyle())
                      .copyWith(color: theme.mutedForeground),
              child: description!,
            ),
          ],
          const SizedBox(height: 16),
          content,
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (cancelLabel != null) ...[
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    foregroundColor: theme.foreground,
                    textStyle: const TextStyle(fontSize: 14),
                  ),
                  child: Text(cancelLabel!),
                ),
                const SizedBox(width: 8),
              ],
              if (confirmLabel != null)
                ShadcnButton(
                  onPressed: () {
                    onConfirm?.call();
                    Navigator.of(context).pop();
                  },
                  child: Text(confirmLabel!),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
