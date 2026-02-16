import 'package:flutter/material.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnDropdownItem {
  final String label;
  final VoidCallback onTap;

  const ShadcnDropdownItem({required this.label, required this.onTap});
}

class ShadcnDropdownMenu extends StatelessWidget {
  final Widget trigger;
  final List<ShadcnDropdownItem> items;

  const ShadcnDropdownMenu({
    super.key,
    required this.trigger,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    final theme = ShadcnTheme.of(context);
    return PopupMenuButton<ShadcnDropdownItem>(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(theme.radiusMd),
        side: BorderSide(color: theme.border),
      ),
      color: theme.background,
      elevation: 6,
      itemBuilder: (_) => items
          .map(
            (item) => PopupMenuItem<ShadcnDropdownItem>(
              value: item,
              textStyle: TextStyle(color: theme.foreground, fontSize: 14),
              child: Text(item.label),
            ),
          )
          .toList(),
      onSelected: (item) => item.onTap(),
      child: trigger,
    );
  }
}
