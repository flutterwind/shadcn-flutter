import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/plugin/install.dart';

class ShadcnTextarea extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final int? minLines;
  final int? maxLines;
  final FocusNode? focusNode;
  final String? className;
  final bool invalid;
  final bool enabled;
  final bool readOnly;

  const ShadcnTextarea({
    super.key,
    this.controller,
    this.hintText,
    this.onChanged,
    this.minLines = 3,
    this.maxLines = 6,
    this.focusNode,
    this.className,
    this.invalid = false,
    this.enabled = true,
    this.readOnly = false,
  });

  @override
  State<ShadcnTextarea> createState() => _ShadcnTextareaState();
}

class _ShadcnTextareaState extends State<ShadcnTextarea> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    installShadcnFlutter();

    final baseClasses = mergeClasses([
      'flex min-h-16 w-full rounded-md border border-input bg-transparent px-3 py-2 text-base shadow-xs outline-none md:text-sm',
      'placeholder:text-muted-foreground',
      'disabled:cursor-not-allowed disabled:opacity-50',
      'focus-visible:ring-ring/20 focus-visible:ring-[3px]',
      'dark:bg-input/30',
      widget.className,
    ]);

    Widget textarea = TextField(
      controller: widget.controller,
      focusNode: _focusNode,
      onChanged: widget.onChanged,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      minLines: widget.minLines,
      maxLines: widget.maxLines,
      decoration: InputDecoration(
        hintText: widget.hintText,
        // Remove ALL Material borders - FlutterWind handles this via className wrapper
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        // Remove all padding - FlutterWind handles this via px-3, py-2
        contentPadding: EdgeInsets.zero,
        isDense: true,
        filled: false,
        isCollapsed: true,
        // Ensure no Material focus/hover effects interfere
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
    ).className(
      baseClasses,
      invalid: widget.invalid,
    );

    return textarea;
  }
}
