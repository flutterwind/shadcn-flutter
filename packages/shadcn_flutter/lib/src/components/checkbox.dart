import 'package:flutter/material.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;

  const ShadcnCheckbox({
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
        Theme(
          data: Theme.of(context).copyWith(
            checkboxTheme: CheckboxThemeData(
              side: BorderSide(color: theme.border),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              fillColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) return theme.primary;
                return Colors.transparent;
              }),
              checkColor: WidgetStatePropertyAll(theme.primaryForeground),
            ),
          ),
          child: Checkbox(
            value: value,
            onChanged: (next) => onChanged(next ?? false),
          ),
        ),
        if (label != null)
          Text(label!, style: TextStyle(color: theme.foreground, fontSize: 14)),
      ],
    );
  }
}
