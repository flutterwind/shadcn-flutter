import 'package:flutter/material.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnTabItem {
  final String label;
  final Widget child;

  const ShadcnTabItem({required this.label, required this.child});
}

class ShadcnTabs extends StatelessWidget {
  final List<ShadcnTabItem> tabs;
  final int initialIndex;

  const ShadcnTabs({super.key, required this.tabs, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    final length = tabs.length;
    final theme = ShadcnTheme.of(context);
    return DefaultTabController(
      length: length,
      initialIndex: initialIndex.clamp(0, length - 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: theme.muted,
              borderRadius: BorderRadius.circular(theme.radiusMd),
            ),
            child: TabBar(
              isScrollable: true,
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: theme.background,
                borderRadius: BorderRadius.circular(theme.radiusSm),
                border: Border.all(color: theme.border),
              ),
              labelColor: theme.foreground,
              unselectedLabelColor: theme.mutedForeground,
              labelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              tabs: tabs.map((tab) => Tab(text: tab.label)).toList(),
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 80, maxHeight: 320),
            child: TabBarView(children: tabs.map((tab) => tab.child).toList()),
          ),
        ],
      ),
    );
  }
}
