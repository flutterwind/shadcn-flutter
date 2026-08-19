import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/src/flutterwind_requirement.dart';
import 'package:shadcn_flutter/src/plugin/install.dart';
import 'package:shadcn_flutter/src/theme/shadcn_theme.dart';

class ShadcnInput extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final bool readOnly;
  final FocusNode? focusNode;
  final String? className;
  final bool invalid;
  final String
      type; // HTML-like type: 'text', 'password', 'email', 'number', 'tel', 'url', 'multiline', 'file'
  final int? maxLines;
  final int? minLines;

  // File picker specific
  final ValueChanged<List<PlatformFile>>? onFilesSelected;
  final List<String>? allowedExtensions;
  final bool allowMultiple;
  final String? accept; // MIME-like filter: 'image/*', 'application/pdf', etc.

  const ShadcnInput({
    super.key,
    this.controller,
    this.hintText,
    this.initialValue,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.readOnly = false,
    this.focusNode,
    this.className,
    this.invalid = false,
    this.type = 'text',
    this.maxLines = 1,
    this.minLines,
    this.onFilesSelected,
    this.allowedExtensions,
    this.allowMultiple = false,
    this.accept,
  });

  @override
  State<ShadcnInput> createState() => _ShadcnInputState();
}

class _ShadcnInputState extends State<ShadcnInput> {
  late FocusNode _focusNode;
  List<PlatformFile> _selectedFiles = [];

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  TextInputType _getKeyboardTypeFromType(String type) {
    switch (type) {
      case 'email':
        return TextInputType.emailAddress;
      case 'number':
        return TextInputType.number;
      case 'tel':
      case 'phone':
        return TextInputType.phone;
      case 'url':
        return TextInputType.url;
      case 'multiline':
        return TextInputType.multiline;
      case 'password':
      case 'text':
      default:
        return TextInputType.text;
    }
  }

  FileType _getFileTypeFromAccept(String? accept) {
    if (accept == null) return FileType.any;
    if (accept.startsWith('image/')) return FileType.image;
    if (accept.startsWith('video/')) return FileType.video;
    if (accept.startsWith('audio/')) return FileType.audio;
    return FileType.any;
  }

  Future<void> _pickFiles() async {
    if (!widget.enabled || widget.readOnly) return;

    final fileType = widget.allowedExtensions != null
        ? FileType.custom
        : _getFileTypeFromAccept(widget.accept);

    final result = await FilePicker.platform.pickFiles(
      allowMultiple: widget.allowMultiple,
      type: fileType,
      allowedExtensions: widget.allowedExtensions,
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _selectedFiles = result.files;
      });
      widget.onFilesSelected?.call(result.files);
      // Also fire onChanged with the file name(s) for form compatibility
      final fileNames = result.files.map((f) => f.name).join(', ');
      widget.onChanged?.call(fileNames);
    }
  }

  @override
  Widget build(BuildContext context) {
    ensureFlutterWind(context);
    installShadcnFlutter();

    if (widget.type == 'file') {
      return _buildFileInput(context);
    }

    // All styling handled by FlutterWind classes — including focus ring
    final baseClasses = mergeClasses([
      'h-9 w-full min-w-0',
      'rounded-md border border-input bg-transparent',
      'px-3 py-1 text-base text-foreground',
      'shadow-xs',
      'disabled:pointer-events-none disabled:cursor-not-allowed disabled:opacity-50',
      'dark:bg-input/30',
      'md:text-sm',
      // Focus ring — handled entirely by FlutterWind
      'focus-visible:ring-ring/20 focus-visible:ring-[3px]',
      widget.className,
    ]);

    final keyboardType = _getKeyboardTypeFromType(widget.type);
    final obscureText = widget.type == 'password';

    // Resolve hint style color from the theme
    final theme = ShadcnTheme.of(context);

    return TextField(
      controller: widget.controller,
      focusNode: _focusNode,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      enableInteractiveSelection: true,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      keyboardType: keyboardType,
      obscureText: obscureText,
      maxLines: obscureText ? 1 : widget.maxLines,
      minLines: widget.minLines,
      cursorColor: theme.primary,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: theme.mutedForeground),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        isDense: true,
        filled: false,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
    ).className(baseClasses, invalid: widget.invalid);
  }

  Widget _buildFileInput(BuildContext context) {
    final hasFiles = _selectedFiles.isNotEmpty;
    final displayText = hasFiles
        ? _selectedFiles.map((f) => f.name).join(', ')
        : null;
    final hintText = widget.hintText ?? 'No file chosen';

    final baseClasses = mergeClasses([
      'h-9 w-full min-w-0',
      'rounded-md border border-input bg-transparent',
      'text-base shadow-xs',
      'disabled:pointer-events-none disabled:cursor-not-allowed disabled:opacity-50',
      'dark:bg-input/30',
      'md:text-sm',
      'focus-visible:ring-ring/20 focus-visible:ring-[3px]',
      widget.className,
    ]);

    return GestureDetector(
      onTap: _pickFiles,
      child: IntrinsicHeight(
        child: Row(
          children: [
            // "Choose file" button area
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
              'Choose file',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
          const SizedBox(width: 12),
          // File name display
          Expanded(
            child: Text(
              displayText ?? hintText,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: hasFiles
                        ? Theme.of(context).colorScheme.onSurface
                        : Theme.of(context).hintColor,
                  ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
        ),
      ),
    ).className(baseClasses, invalid: widget.invalid);
  }
}
