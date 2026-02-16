import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/plugin/install.dart';
import 'package:shadcn_flutter/src/components/input.dart';
import 'package:shadcn_flutter/src/components/textarea.dart';
import 'package:shadcn_flutter/src/components/button.dart';

class InputGroup extends StatelessWidget {
  final List<Widget> children;
  final String? className;

  const InputGroup({super.key, required this.children, this.className});

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    installShadcnFlutter();

    final baseClasses = mergeClasses([
      'border-input dark:bg-input/30 relative flex w-full items-center rounded-md border shadow-xs outline-none',
      'h-9 min-w-0',
      // Focus state - when child input has focus
      // Note: We'll handle this via state management in a StatefulWidget if needed
      className,
    ]);

    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: children.map((child) {
          // Wrap flex children (input/textarea) in Expanded to give bounded width
          if (child is InputGroupInput || child is InputGroupTextarea) {
            return Expanded(child: child);
          }
          return child;
        }).toList(),
      ),
    ).className(baseClasses);
  }
}

enum InputGroupAddonAlign { inlineStart, inlineEnd, blockStart, blockEnd }

class InputGroupAddon extends StatelessWidget {
  final List<Widget> children;
  final String? className;
  final InputGroupAddonAlign align;

  const InputGroupAddon({
    super.key,
    required this.children,
    this.className,
    this.align = InputGroupAddonAlign.inlineStart,
  });

  @override
  Widget build(BuildContext context) {
    String alignClasses = switch (align) {
      InputGroupAddonAlign.inlineStart => 'order-first pl-3',
      InputGroupAddonAlign.inlineEnd => 'order-last pr-3',
      InputGroupAddonAlign.blockStart =>
        'order-first w-full justify-start px-3 pt-3',
      InputGroupAddonAlign.blockEnd =>
        'order-last w-full justify-start px-3 pb-3',
    };

    final resolvedClasses = mergeClasses([
      'text-muted-foreground flex h-auto cursor-text items-center justify-center gap-2 py-1.5 text-sm font-medium select-none',
      alignClasses,
      className,
    ]);

    return GestureDetector(
      onTap: () {
        // TODO: Focus the input inside the parent InputGroup
      },
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    ).className(resolvedClasses);
  }
}

class InputGroupButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final String variant;
  final String size;
  final String? className;

  const InputGroupButton({
    super.key,
    required this.child,
    this.onPressed,
    this.variant = 'ghost',
    this.size = 'xs',
    this.className,
  });

  @override
  Widget build(BuildContext context) {
    final sizeClasses = switch (size) {
      'xs' => 'h-6 gap-1 px-2 rounded-[calc(var(--radius)-5px)]',
      'sm' => 'h-8 px-2.5 gap-1.5 rounded-md',
      'icon-xs' => 'size-6 rounded-[calc(var(--radius)-5px)] p-0',
      'icon-sm' => 'size-8 p-0',
      _ => 'h-6 gap-1 px-2',
    };

    final buttonClassName = mergeClasses([
      'text-sm shadow-none flex gap-2 items-center',
      sizeClasses,
      className,
    ]);

    return ShadcnButton(
      onPressed: onPressed,
      variant: variant,
      className: buttonClassName,
      child: child,
    );
  }
}

class InputGroupText extends StatelessWidget {
  final Widget child;
  final String? className;

  const InputGroupText({super.key, required this.child, this.className});

  @override
  Widget build(BuildContext context) {
    final resolvedClasses = mergeClasses([
      'text-muted-foreground flex items-center gap-2 text-sm',
      className,
    ]);

    return Container(child: child).className(resolvedClasses);
  }
}

class InputGroupInput extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final FocusNode? focusNode;
  final String? className;
  final bool invalid;
  final String type;

  const InputGroupInput({
    super.key,
    this.controller,
    this.hintText,
    this.onChanged,
    this.enabled = true,
    this.focusNode,
    this.className,
    this.invalid = false,
    this.type = 'text',
  });

  @override
  Widget build(BuildContext context) {
    final inputClassName = mergeClasses([
      'flex-1 rounded-none border-0 bg-transparent shadow-none focus-visible:ring-0 dark:bg-transparent',
      className,
    ]);

    return ShadcnInput(
      controller: controller,
      hintText: hintText,
      onChanged: onChanged,
      enabled: enabled,
      focusNode: focusNode,
      className: inputClassName,
      invalid: invalid,
      type: type,
    );
  }
}

class InputGroupTextarea extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final FocusNode? focusNode;
  final String? className;
  final bool invalid;
  final int? maxLines;
  final int? minLines;

  const InputGroupTextarea({
    super.key,
    this.controller,
    this.hintText,
    this.onChanged,
    this.enabled = true,
    this.focusNode,
    this.className,
    this.invalid = false,
    this.maxLines,
    this.minLines,
  });

  @override
  Widget build(BuildContext context) {
    final textareaClassName = mergeClasses([
      'flex-1 resize-none rounded-none border-0 bg-transparent py-3 shadow-none focus-visible:ring-0 dark:bg-transparent',
      className,
    ]);

    return ShadcnTextarea(
      controller: controller,
      hintText: hintText,
      onChanged: onChanged,
      enabled: enabled,
      focusNode: focusNode,
      className: textareaClassName,
      invalid: invalid,
      maxLines: maxLines,
      minLines: minLines,
    );
  }
}
