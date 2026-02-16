import 'package:flutter/material.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnSelect<T> extends StatelessWidget {
  final T? value;
  final ValueChanged<T?> onChanged;
  final List<DropdownMenuItem<T>> items;
  final String? hint;

  const ShadcnSelect({
    super.key,
    required this.value,
    required this.onChanged,
    required this.items,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    final theme = ShadcnTheme.of(context);
    return DropdownButtonFormField<T>(
      initialValue: value,
      items: items,
      onChanged: onChanged,
      isExpanded: true,
      style: TextStyle(color: theme.foreground, fontSize: 14),
      dropdownColor: theme.background,
      iconEnabledColor: theme.mutedForeground,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: theme.mutedForeground),
        filled: true,
        fillColor: theme.background,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(theme.radiusMd),
          borderSide: BorderSide(color: theme.input),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(theme.radiusMd),
          borderSide: BorderSide(color: theme.input),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(theme.radiusMd),
          borderSide: BorderSide(color: theme.foreground, width: 1.2),
        ),
      ),
    );
  }
}
