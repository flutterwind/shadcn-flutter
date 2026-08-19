import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';

// ─── Accordion (root) ───

enum ShadcnAccordionType { single, multiple }

class ShadcnAccordion extends StatefulWidget {
  /// The accordion items.
  final List<ShadcnAccordionItem> items;

  /// Whether one or multiple items can be open simultaneously.
  final ShadcnAccordionType type;

  /// The key(s) of initially expanded items (by index).
  final Set<int> defaultExpanded;

  /// Whether items can all be collapsed. Only relevant for [ShadcnAccordionType.single].
  final bool collapsible;

  /// Additional utility classes.
  final String? className;

  const ShadcnAccordion({
    super.key,
    required this.items,
    this.type = ShadcnAccordionType.single,
    this.defaultExpanded = const {},
    this.collapsible = true,
    this.className,
  });

  @override
  State<ShadcnAccordion> createState() => _ShadcnAccordionState();
}

class _ShadcnAccordionState extends State<ShadcnAccordion> {
  late Set<int> _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = Set<int>.from(widget.defaultExpanded);
  }

  void _toggle(int index) {
    setState(() {
      if (_expanded.contains(index)) {
        if (widget.type == ShadcnAccordionType.single && !widget.collapsible) {
          return;
        }
        _expanded.remove(index);
      } else {
        if (widget.type == ShadcnAccordionType.single) {
          _expanded.clear();
        }
        _expanded.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);

    final resolvedClasses = mergeClasses([
      'flex flex-col',
      widget.className,
    ]);

    return List.generate(widget.items.length, (index) {
      final item = widget.items[index];
      final isExpanded = _expanded.contains(index);
      final isLast = index == widget.items.length - 1;
      return _ShadcnAccordionItemWidget(
        item: item,
        isExpanded: isExpanded,
        isLast: isLast,
        onToggle: () => _toggle(index),
      ) as Widget;
    }).className(resolvedClasses);
  }
}

// ─── AccordionItem (data) ───

class ShadcnAccordionItem {
  /// The trigger/header content.
  final Widget title;

  /// The expandable body content.
  final Widget content;

  /// Whether this item is disabled.
  final bool disabled;

  const ShadcnAccordionItem({
    required this.title,
    required this.content,
    this.disabled = false,
  });
}

// ─── AccordionItem (widget) ───

class _ShadcnAccordionItemWidget extends StatefulWidget {
  final ShadcnAccordionItem item;
  final bool isExpanded;
  final bool isLast;
  final VoidCallback onToggle;

  const _ShadcnAccordionItemWidget({
    required this.item,
    required this.isExpanded,
    required this.isLast,
    required this.onToggle,
  });

  @override
  State<_ShadcnAccordionItemWidget> createState() =>
      _ShadcnAccordionItemWidgetState();
}

class _ShadcnAccordionItemWidgetState extends State<_ShadcnAccordionItemWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _heightFactor;
  late Animation<double> _iconRotation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
      value: widget.isExpanded ? 1.0 : 0.0,
    );
    _heightFactor = _controller.drive(CurveTween(curve: Curves.easeInOut));
    _iconRotation = _controller.drive(
      Tween<double>(begin: 0, end: 0.5),
    );
  }

  @override
  void didUpdateWidget(covariant _ShadcnAccordionItemWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != oldWidget.isExpanded) {
      if (widget.isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final borderClass = widget.isLast ? '' : 'border-b border-border';

    return [
      // ─── Trigger ───
      [
        Expanded(
          child: DefaultTextStyle.merge(
            style: const TextStyle(),
            child: widget.item.title,
          ),
        ).className(
          'text-sm font-medium ${widget.item.disabled ? "text-muted-foreground" : "text-foreground"}',
        ),
        RotationTransition(
          turns: _iconRotation,
          child: Icon(Icons.keyboard_arrow_down, size: 16)
              .className('text-muted-foreground'),
        ),
      ]
          .className(
              'flex flex-row items-center py-4 ${widget.item.disabled ? "opacity-50" : ""}')
          .withGestures(onTap: widget.item.disabled ? null : widget.onToggle),
      // ─── Content ───
      AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return ClipRect(
            child: Align(
              alignment: Alignment.topLeft,
              heightFactor: _heightFactor.value,
              child: child,
            ),
          );
        },
        child: DefaultTextStyle.merge(
          style: const TextStyle(),
          child: widget.item.content,
        ).className('text-sm text-muted-foreground pb-4'),
      ),
    ].className('flex flex-col $borderClass');
  }
}

