import 'package:flutter/material.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;

  const ShadcnSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    final theme = ShadcnTheme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: theme.primaryForeground,
          activeTrackColor: theme.primary,
          inactiveThumbColor: theme.background,
          inactiveTrackColor: theme.border,
        ),
        if (label != null) ...[
          const SizedBox(width: 8),
          Text(label!, style: TextStyle(color: theme.foreground, fontSize: 14)),
        ],
      ],
    );
  }
}
