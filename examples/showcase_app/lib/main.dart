import 'package:flutter/material.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

void main() {
  runApp(const ShowcaseApp());
}

class ShowcaseApp extends StatefulWidget {
  const ShowcaseApp({super.key});

  @override
  State<ShowcaseApp> createState() => _ShowcaseAppState();
}

class _ShowcaseAppState extends State<ShowcaseApp> {
  bool dark = false;
  bool checked = false;
  bool switchValue = true;
  String radio = 'starter';
  String select = 'starter';
  int tab = 0;
  bool _isReady = false;

  @override
  Widget build(BuildContext context) {
    return ShadcnFlutterApp(
      title: 'shadcn_flutter showcase',
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      // Custom splash/loading screen
      loadingWidget: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(brightness: Brightness.dark, useMaterial3: true),
        home: Scaffold(
          backgroundColor: Color(0xFF09090B),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.widgets_outlined, size: 80, color: Colors.white),
                SizedBox(height: 24),
                Text(
                  'shadcn_flutter',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'showcase',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white60,
                    letterSpacing: 2,
                  ),
                ),
                SizedBox(height: 24),
                SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      // Callback when initialization completes
      onInitComplete: () {
        setState(() {
          _isReady = true;
        });
      },
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text('shadcn_flutter showcase'),
          actions: [
            ShadcnSwitch(
              value: dark,
              onChanged: (v) => setState(() => dark = v),
              label: 'Dark',
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              ShadcnCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Buttons (Variants)'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: const [
                        ShadcnButton(onPressed: _noop, child: Text('Default')),
                        ShadcnButton(
                          onPressed: _noop,
                          variant: 'secondary',
                          child: Text('Secondary'),
                        ),
                        ShadcnButton(
                          onPressed: _noop,
                          variant: 'destructive',
                          child: Text('Destructive'),
                        ),
                        ShadcnButton(
                          onPressed: _noop,
                          variant: 'outline',
                          child: Text('Outline'),
                        ),
                        ShadcnButton(
                          onPressed: _noop,
                          variant: 'ghost',
                          child: Text('Ghost'),
                        ),
                        ShadcnButton(
                          onPressed: _noop,
                          variant: 'link',
                          child: Text('Link'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Buttons (Sizes)'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: const [
                        ShadcnButton(
                          onPressed: _noop,
                          size: 'xs',
                          child: Text('XS'),
                        ),
                        ShadcnButton(
                          onPressed: _noop,
                          size: 'sm',
                          child: Text('Small'),
                        ),
                        ShadcnButton(
                          onPressed: _noop,
                          size: 'default',
                          child: Text('Default'),
                        ),
                        ShadcnButton(
                          onPressed: _noop,
                          size: 'lg',
                          child: Text('Large'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Button Groups'),
                    const SizedBox(height: 8),
                    ButtonGroup(
                      children: [
                        ShadcnButton(
                          child: Text('Archive'),
                          onPressed: _noop,
                          variant: 'outline',
                        ),
                        ShadcnButton(
                          child: Text('Report'),
                          onPressed: _noop,
                          variant: 'outline',
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Group with separator
                    ButtonGroup(
                      children: [
                        ShadcnButton(
                          child: Text('One'),
                          onPressed: _noop,
                          variant: 'secondary',
                        ),
                        ButtonGroupSeparator(),
                        ShadcnButton(
                          child: Text('Two'),
                          onPressed: _noop,
                          variant: 'secondary',
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Nested button groups (matching Shadcn demo)
                    ButtonGroup(
                      children: [
                        ButtonGroup(
                          children: [
                            ShadcnButton(
                              onPressed: _noop,
                              size: 'sm',
                              variant: 'outline',
                              child: Icon(
                                Icons.keyboard_double_arrow_left_outlined,
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                        ButtonGroup(
                          children: [
                            ShadcnButton(
                              child: Text('Archive'),
                              onPressed: _noop,
                              size: 'sm',
                              variant: 'outline',
                            ),
                            ShadcnButton(
                              child: Text('Report'),
                              onPressed: _noop,
                              size: 'sm',
                              variant: 'outline',
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Vertical button group
                    ButtonGroup(
                      orientation: Axis.vertical,
                      children: [
                        ShadcnButton(
                          child: Icon(Icons.add, size: 16),
                          onPressed: _noop,
                          size: 'sm',
                          variant: 'outline',
                        ),
                        ShadcnButton(
                          child: Icon(Icons.remove, size: 16),
                          onPressed: _noop,
                          size: 'sm',
                          variant: 'outline',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: const ShadcnInput(hintText: 'Text Input', type: 'text'),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ShadcnInput(hintText: 'Text Input', type: 'file', accept: 'image/*', onFilesSelected: (files) {
    print(files.first.name);
  },),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: const ShadcnInput(hintText: 'Email', type: 'email'),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: const ShadcnInput(hintText: 'Password', type: 'password'),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: const ShadcnInput(hintText: 'Number', type: 'number'),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: const ShadcnInput(hintText: 'Phone', type: 'tel'),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: const ShadcnInput(hintText: 'URL', type: 'url'),
              ),
              const SizedBox(height: 16),

              // ─── Input Groups ───
              ShadcnCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Input Groups'),
                    const SizedBox(height: 12),

                    // Search with icon + trailing text
                    InputGroup(
                      className: 'max-w-xs',
                      children: [
                        InputGroupAddon(
                          children: [Icon(Icons.search, size: 16)],
                        ),
                        InputGroupInput(hintText: 'Search...'),
                        InputGroupAddon(
                          align: InputGroupAddonAlign.inlineEnd,
                          children: [Text('⌘K')],
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // URL input with prefix addon
                    InputGroup(
                      className: 'max-w-sm',
                      children: [
                        InputGroupAddon(
                          children: [Text('https://')],
                        ),
                        InputGroupInput(hintText: 'example.com'),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Input with button addon
                    InputGroup(
                      className: 'max-w-sm',
                      children: [
                        InputGroupInput(hintText: 'Enter email'),
                        InputGroupAddon(
                          align: InputGroupAddonAlign.inlineEnd,
                          children: [
                            InputGroupButton(
                              onPressed: _noop,
                              child: Text('Subscribe'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: const ShadcnTextarea(hintText: 'Textarea'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ShadcnCheckbox(
                    value: checked,
                    label: 'Checkbox',
                    onChanged: (v) => setState(() => checked = v),
                  ),
                  const SizedBox(width: 12),
                  ShadcnBadge(
                    variant: checked ? 'default' : 'secondary',
                    child: Text(checked ? 'Enabled' : 'Muted'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ShadcnRadioGroup<String>(
                value: radio,
                onChanged: (v) => setState(() => radio = v ?? radio),
                options: const [
                  ShadcnRadioOption(value: 'starter', label: 'Starter'),
                  ShadcnRadioOption(value: 'pro', label: 'Pro'),
                ],
              ),
              const SizedBox(height: 16),
              ShadcnSelect<String>(
                value: select,
                onChanged: (v) => setState(() => select = v ?? select),
                hint: 'Select plan',
                items: const [
                  DropdownMenuItem(value: 'starter', child: Text('Starter')),
                  DropdownMenuItem(value: 'pro', child: Text('Pro')),
                ],
              ),
              const SizedBox(height: 16),
              ShadcnTabs(
                initialIndex: tab,
                tabs: const [
                  ShadcnTabItem(
                    label: 'Preview',
                    child: Center(child: Text('Preview content')),
                  ),
                  ShadcnTabItem(
                    label: 'Code',
                    child: Center(child: Text('Code content')),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ShadcnDropdownMenu(
                    trigger: const Icon(Icons.more_horiz),
                    items: const [
                      ShadcnDropdownItem(label: 'Edit', onTap: _noop),
                      ShadcnDropdownItem(label: 'Delete', onTap: _noop),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Builder(
                    builder: (dialogContext) => ShadcnButton(
                      onPressed: () {
                        ShadcnDialog.show(
                          dialogContext,
                          title: const Text('Delete item?'),
                          description: const Text(
                            'This action cannot be undone.',
                          ),
                          content: const Text(
                            'Are you sure you want to continue?',
                          ),
                          confirmLabel: 'Delete',
                          cancelLabel: 'Cancel',
                        );
                      },
                      variant: 'outline',
                      child: const Text('Open Dialog'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _noop() {}
