import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';

class ButtonGroupScope extends InheritedWidget {
  final Axis orientation;
  final int index;
  final int total;

  const ButtonGroupScope({
    super.key,
    required super.child,
    required this.orientation,
    required this.index,
    required this.total,
  });

  bool get isFirst => index == 0;
  bool get isLast => index == total - 1;
  bool get isHorizontal => orientation == Axis.horizontal;
  bool get isVertical => orientation == Axis.vertical;

  static ButtonGroupScope? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ButtonGroupScope>();
  }

  @override
  bool updateShouldNotify(ButtonGroupScope oldWidget) {
    return orientation != oldWidget.orientation ||
        index != oldWidget.index ||
        total != oldWidget.total;
  }
}

class ButtonGroup extends StatelessWidget {
  final List<Widget> children;
  final Axis orientation;
  final String? className;

  const ButtonGroup({
    super.key,
    required this.children,
    this.orientation = Axis.horizontal,
    this.className,
  });

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);

    // React: "flex w-fit items-stretch"
    // We use Flex (Row/Column)
    // "has-[>[data-slot=button-group]]:gap-2" -> nested groups have gap
    // "has-[select...]:rounded-r-md" -> handled by child logic ideally

    final baseClasses = mergeClasses([
      'flex items-stretch w-fit', // w-fit handled by MainAxisSize.min
      orientation == Axis.vertical ? 'flex-col' : '',
      className,
    ]);

    // If nested, we might need gap. React logic says:
    // has-[>[data-slot=button-group]]:gap-2
    // We can check if children are ButtonGroups?
    // For simplicity, let's assume manual gap control or default gap 0 for merged borders.
    // Button groups usually have 0 gap so borders merge.

    Widget flexWidget = Flex(
      direction: orientation,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children.asMap().entries.expand((entry) {
        final index = entry.key;
        final child = entry.value;

        final wrappedChild = ButtonGroupScope(
          index: index,
          total: children.length,
          orientation: orientation,
          child: child,
        );

        // Add gap-2 (8px) before ButtonGroup children (nested groups)
        // This matches React's: has-[>[data-slot=button-group]]:gap-2
        if (index > 0 && child is ButtonGroup) {
          return [
            SizedBox(
              width: orientation == Axis.horizontal ? 8 : null,
              height: orientation == Axis.vertical ? 8 : null,
            ),
            wrappedChild,
          ];
        }
        
        return [wrappedChild];
      }).toList(),
    );

    // Wrap in intrinsic sizing to handle stretch with unbounded constraints
    if (orientation == Axis.horizontal) {
      flexWidget = IntrinsicHeight(child: flexWidget);
    } else {
      flexWidget = IntrinsicWidth(child: flexWidget);
    }

    return flexWidget.className(baseClasses);
  }
}

class ButtonGroupText extends StatelessWidget {
  final Widget child;
  final String? className;

  const ButtonGroupText({
    super.key,
    required this.child,
    this.className,
  });

  @override
  Widget build(BuildContext context) {
    final scope = ButtonGroupScope.of(context);
    
    // Apply group styling logic if inside a group
    String groupClasses = '';
    if (scope != null) {
        if (scope.isHorizontal) {
            if (!scope.isFirst) groupClasses += ' rounded-l-none border-l-0';
            if (!scope.isLast) groupClasses += ' rounded-r-none';
        } else {
            if (!scope.isFirst) groupClasses += ' rounded-t-none border-t-0';
            if (!scope.isLast) groupClasses += ' rounded-b-none';
        }
    }

    final resolvedClasses = mergeClasses([
      'bg-muted flex items-center gap-2 rounded-md border px-4 text-sm font-medium shadow-xs border-input',
      // "[&_svg]:pointer-events-none [&_svg:not([class*='size-'])]:size-4" -> Handled by IconTheme
      groupClasses,
      className
    ]);

    return SizedBox(
      child: IconTheme(
        data: const IconThemeData(size: 16.0),
        child: DefaultTextStyle.merge(
           style: const TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
           child: child
        ),
      ),
    ).className(resolvedClasses);
  }
}

class ButtonGroupSeparator extends StatelessWidget {
  final String? className;
  final Axis? orientation; // override group orientation??
  // React Separator takes orientation.
  // In ButtonGroupVertical, separator is horizontal (width full, height 1px)
  // In ButtonGroupHorizontal, separator is vertical (width 1px, height full)

  const ButtonGroupSeparator({
    super.key,
    this.className,
    this.orientation,
  });

  @override
  Widget build(BuildContext context) {
    final scope = ButtonGroupScope.of(context);
    final axis = orientation ?? (scope?.orientation == Axis.horizontal ? Axis.vertical : Axis.horizontal);

    final resolvedClasses = mergeClasses([
      'bg-input',
      axis == Axis.vertical ? 'w-[1px] h-full' : 'h-[1px] w-full',
      className
    ]);

    return SizedBox(
        width: axis == Axis.vertical ? 1 : null,
        height: axis == Axis.horizontal ? 1 : null, 
    ).className(resolvedClasses);
  }
}
