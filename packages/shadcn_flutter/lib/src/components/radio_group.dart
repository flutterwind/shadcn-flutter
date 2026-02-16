import 'package:flutter/material.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnRadioOption<T> {
  final T value;
  final String label;

  const ShadcnRadioOption({required this.value, required this.label});
}

class ShadcnRadioGroup<T> extends StatelessWidget {
  final T? value;
  final ValueChanged<T?> onChanged;
  final List<ShadcnRadioOption<T>> options;

  const ShadcnRadioGroup({
    super.key,
    required this.value,
    required this.onChanged,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    final theme = ShadcnTheme.of(context);
    return RadioGroup<T>(
      groupValue: value,
      onChanged: onChanged,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: options
            .map(
              (option) => ListTile(
                contentPadding: EdgeInsets.zero,
                visualDensity: const VisualDensity(
                  horizontal: -2,
                  vertical: -2,
                ),
                leading: Radio<T>(
                  value: option.value,
                  activeColor: theme.primary,
                  fillColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return theme.primary;
                    }
                    return theme.border;
                  }),
                ),
                title: Text(
                  option.label,
                  style: TextStyle(color: theme.foreground, fontSize: 14),
                ),
                onTap: () => onChanged(option.value),
              ),
            )
            .toList(),
      ),
    );
  }
}
