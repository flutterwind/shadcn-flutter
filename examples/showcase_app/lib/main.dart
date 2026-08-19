import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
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

  @override
  Widget build(BuildContext context) {
    return ShadcnFlutterApp(
      title: 'shadcn_flutter showcase',
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: _ShowcaseHome(
        dark: dark,
        onDarkChanged: (v) => setState(() => dark = v),
      ),
    );
  }
}

// ─── Sidebar Navigation ───

class _ComponentEntry {
  final String label;
  final IconData icon;
  final Widget Function() builder;

  const _ComponentEntry({
    required this.label,
    required this.icon,
    required this.builder,
  });
}

class _ShowcaseHome extends StatefulWidget {
  final bool dark;
  final ValueChanged<bool> onDarkChanged;

  const _ShowcaseHome({required this.dark, required this.onDarkChanged});

  @override
  State<_ShowcaseHome> createState() => _ShowcaseHomeState();
}

class _ShowcaseHomeState extends State<_ShowcaseHome> {
  int _selectedIndex = 0;

  static final List<_ComponentEntry> _entries = [
    _ComponentEntry(
        label: 'Accordion',
        icon: Icons.expand_more,
        builder: () => const _AccordionShowcase()),
    _ComponentEntry(
        label: 'Badge',
        icon: Icons.label_outline,
        builder: () => const _BadgeShowcase()),
    _ComponentEntry(
        label: 'Button',
        icon: Icons.smart_button,
        builder: () => const _ButtonShowcase()),
    _ComponentEntry(
        label: 'Button Group',
        icon: Icons.view_column_outlined,
        builder: () => const _ButtonGroupShowcase()),
    _ComponentEntry(
        label: 'Card',
        icon: Icons.credit_card,
        builder: () => const _CardShowcase()),
    _ComponentEntry(
        label: 'Checkbox',
        icon: Icons.check_box_outlined,
        builder: () => const _CheckboxShowcase()),
    _ComponentEntry(
        label: 'Dialog',
        icon: Icons.open_in_new,
        builder: () => const _DialogShowcase()),
    _ComponentEntry(
        label: 'Dropdown Menu',
        icon: Icons.menu,
        builder: () => const _DropdownMenuShowcase()),
    _ComponentEntry(
        label: 'Input',
        icon: Icons.text_fields,
        builder: () => const _InputShowcase()),
    _ComponentEntry(
        label: 'Input Group',
        icon: Icons.group_work_outlined,
        builder: () => const _InputGroupShowcase()),
    _ComponentEntry(
        label: 'Radio Group',
        icon: Icons.radio_button_checked,
        builder: () => const _RadioGroupShowcase()),
    _ComponentEntry(
        label: 'Select',
        icon: Icons.arrow_drop_down_circle_outlined,
        builder: () => const _SelectShowcase()),
    _ComponentEntry(
        label: 'Switch',
        icon: Icons.toggle_on_outlined,
        builder: () => const _SwitchShowcase()),
    _ComponentEntry(
        label: 'Tabs',
        icon: Icons.tab,
        builder: () => const _TabsShowcase()),
    _ComponentEntry(
        label: 'Textarea',
        icon: Icons.notes,
        builder: () => const _TextareaShowcase()),
  ];

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 768;

    return Scaffold(
      backgroundColor: Colors.transparent,
      drawer: isWide ? null : Drawer(child: _buildSidebar()),
      body: Row(
        children: [
          if (isWide)
            _buildSidebar().className('w-60 border-r border-border'),
          Expanded(
            child: Column(
              children: [
                _buildHeader(isWide),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: _entries[_selectedIndex].builder(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ).className('bg-background h-full'),
    );
  }

  Widget _buildHeader(bool isWide) {
    return [
      if (!isWide)
        Builder(
          builder: (ctx) => GestureDetector(
            onTap: () => Scaffold.of(ctx).openDrawer(),
            child: Icon(Icons.menu, size: 20)
                .className('text-foreground mr-2'),
          ),
        ),
      Text(_entries[_selectedIndex].label)
          .className('text-lg font-semibold text-foreground'),
      const Spacer(),
      ShadcnSwitch(
        value: widget.dark,
        onChanged: widget.onDarkChanged,
        label: 'Dark',
      ),
    ].className('flex flex-row items-center px-4 py-3 border-b border-border');
  }

  Widget _buildSidebar() {
    return [
      // Header
      [
        Icon(Icons.widgets_outlined, size: 20)
            .className('text-foreground'),
        Text('shadcn_flutter')
            .className('text-sm font-semibold text-foreground ml-2'),
      ].className('flex flex-row items-center px-4 pt-5 pb-2'),
      Text('Component Showcase')
          .className('text-xs text-muted-foreground px-4'),
      Container().className('h-3'),
      Divider(height: 1).className('border-border'),
      Container().className('h-2'),
      // Nav items
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          itemCount: _entries.length,
          itemBuilder: (context, index) {
            final entry = _entries[index];
            final isSelected = index == _selectedIndex;
            return GestureDetector(
              onTap: () {
                setState(() => _selectedIndex = index);
                if (MediaQuery.of(context).size.width < 768) {
                  Navigator.of(context).pop();
                }
              },
              child: [
                Icon(entry.icon, size: 16).className(
                    isSelected
                        ? 'text-accent-foreground'
                        : 'text-muted-foreground'),
                Text(entry.label).className(
                    'text-xs ml-2.5 ${isSelected ? "font-medium text-accent-foreground" : "font-normal text-foreground"}'),
              ].className(
                  'flex flex-row items-center px-3 py-2 rounded-md my-0.5 ${isSelected ? "bg-accent" : "bg-transparent"}'),
            );
          },
        ),
      ),
    ].className('flex flex-col bg-background');
  }
}

// ═══════════════════════════════════════════════
//  Component Showcases
// ═══════════════════════════════════════════════

void _noop() {}

// ─── Section Helper ───

class _ShowcaseSection extends StatelessWidget {
  final String title;
  final String? description;
  final Widget child;

  const _ShowcaseSection({
    required this.title,
    this.description,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return [
      Text(title).className('text-base font-semibold text-foreground'),
      if (description != null)
        Text(description!)
            .className('text-sm text-muted-foreground mt-1'),
      Container().className('h-3'),
      child,
      Container().className('h-8'),
    ].className('flex flex-col items-start');
  }
}

// ─── Accordion ───

class _AccordionShowcase extends StatelessWidget {
  const _AccordionShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default',
        description:
            'Single-open accordion with smooth expand/collapse animation.',
        child: ShadcnAccordion(
          className: 'w-[480px]',
          items: const [
            ShadcnAccordionItem(
              title: Text('Is it accessible?'),
              content:
                  Text('Yes. It adheres to the WAI-ARIA design pattern.'),
            ),
            ShadcnAccordionItem(
              title: Text('Is it styled?'),
              content: Text(
                  'Yes. It comes with default styles that matches the other components\' aesthetic.'),
            ),
            ShadcnAccordionItem(
              title: Text('Is it animated?'),
              content: Text(
                  'Yes. It\'s animated by default, but you can disable it if you prefer.'),
            ),
          ],
        ),
      ),
      _ShowcaseSection(
        title: 'Multiple Open',
        description: 'Allow multiple items to be expanded simultaneously.',
        child: ShadcnAccordion(
          className: 'w-[480px]',
          type: ShadcnAccordionType.multiple,
          defaultExpanded: const {0},
          items: const [
            ShadcnAccordionItem(
              title: Text('What is FlutterWind?'),
              content: Text(
                  'FlutterWind is a Tailwind CSS-inspired utility styling engine for Flutter.'),
            ),
            ShadcnAccordionItem(
              title: Text('What is shadcn_flutter?'),
              content: Text(
                  'shadcn_flutter is a component library built on top of FlutterWind, porting the shadcn/ui design system to Flutter.'),
            ),
            ShadcnAccordionItem(
              title: Text('Can I customize it?'),
              content: Text(
                  'Absolutely! All components accept a className prop for FlutterWind utility classes.'),
            ),
          ],
        ),
      ),
    ].className('flex flex-col');
  }
}

// ─── Badge ───

class _BadgeShowcase extends StatelessWidget {
  const _BadgeShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Variants',
        description: 'All badge visual variants.',
        child: [
          const ShadcnBadge(child: Text('Default')),
          const ShadcnBadge(variant: 'secondary', child: Text('Secondary')),
          const ShadcnBadge(variant: 'outline', child: Text('Outline')),
          const ShadcnBadge(
              variant: 'destructive', child: Text('Destructive')),
        ].className('flex flex-row flex-wrap gap-2'),
      ),
    ].className('flex flex-col');
  }
}

// ─── Button ───

class _ButtonShowcase extends StatelessWidget {
  const _ButtonShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Variants',
        description: 'All button visual variants.',
        child: [
          const ShadcnButton(onPressed: _noop, child: Text('Default')),
          const ShadcnButton(
              onPressed: _noop,
              variant: 'secondary',
              child: Text('Secondary')),
          const ShadcnButton(
              onPressed: _noop,
              variant: 'destructive',
              child: Text('Destructive')),
          const ShadcnButton(
              onPressed: _noop,
              variant: 'outline',
              child: Text('Outline')),
          const ShadcnButton(
              onPressed: _noop, variant: 'ghost', child: Text('Ghost')),
          const ShadcnButton(
              onPressed: _noop, variant: 'link', child: Text('Link')),
        ].className('flex flex-row flex-wrap gap-2'),
      ),
      _ShowcaseSection(
        title: 'Sizes',
        description: 'Available button sizes.',
        child: [
          const ShadcnButton(
              onPressed: _noop, size: 'xs', child: Text('XS')),
          const ShadcnButton(
              onPressed: _noop, size: 'sm', child: Text('Small')),
          const ShadcnButton(
              onPressed: _noop, size: 'default', child: Text('Default')),
          const ShadcnButton(
              onPressed: _noop, size: 'lg', child: Text('Large')),
        ].className('flex flex-row flex-wrap gap-2 items-center'),
      ),
      _ShowcaseSection(
        title: 'Icon Buttons',
        child: [
          const ShadcnButton(
              onPressed: _noop,
              size: 'icon-sm',
              variant: 'outline',
              child: Icon(Icons.add, size: 16)),
          const ShadcnButton(
              onPressed: _noop,
              size: 'icon',
              variant: 'outline',
              child: Icon(Icons.settings, size: 16)),
          const ShadcnButton(
              onPressed: _noop,
              size: 'icon-lg',
              variant: 'secondary',
              child: Icon(Icons.favorite, size: 16)),
        ].className('flex flex-row flex-wrap gap-2'),
      ),
      _ShowcaseSection(
        title: 'Disabled',
        child: [
          const ShadcnButton(
              onPressed: null, child: Text('Disabled Default')),
          const ShadcnButton(
              onPressed: null,
              variant: 'outline',
              child: Text('Disabled Outline')),
        ].className('flex flex-row flex-wrap gap-2'),
      ),
    ].className('flex flex-col');
  }
}

// ─── Button Group ───

class _ButtonGroupShowcase extends StatelessWidget {
  const _ButtonGroupShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Horizontal',
        description: 'Buttons grouped horizontally with joined borders.',
        child: ButtonGroup(
          children: [
            ShadcnButton(
                onPressed: _noop,
                variant: 'outline',
                child: Text('Archive')),
            ShadcnButton(
                onPressed: _noop,
                variant: 'outline',
                child: Text('Report')),
          ],
        ),
      ),
      _ShowcaseSection(
        title: 'With Separator',
        child: ButtonGroup(
          children: [
            ShadcnButton(
                onPressed: _noop,
                variant: 'secondary',
                child: Text('One')),
            ButtonGroupSeparator(),
            ShadcnButton(
                onPressed: _noop,
                variant: 'secondary',
                child: Text('Two')),
          ],
        ),
      ),
      _ShowcaseSection(
        title: 'Nested Groups',
        child: ButtonGroup(
          children: [
            ButtonGroup(
              children: [
                ShadcnButton(
                  onPressed: _noop,
                  size: 'sm',
                  variant: 'outline',
                  child: Icon(Icons.keyboard_double_arrow_left_outlined,
                      size: 16),
                ),
              ],
            ),
            ButtonGroup(
              children: [
                ShadcnButton(
                    onPressed: _noop,
                    size: 'sm',
                    variant: 'outline',
                    child: Text('Archive')),
                ShadcnButton(
                    onPressed: _noop,
                    size: 'sm',
                    variant: 'outline',
                    child: Text('Report')),
              ],
            ),
          ],
        ),
      ),
      _ShowcaseSection(
        title: 'Vertical',
        child: ButtonGroup(
          orientation: Axis.vertical,
          children: [
            ShadcnButton(
                onPressed: _noop,
                size: 'sm',
                variant: 'outline',
                child: Icon(Icons.add, size: 16)),
            ShadcnButton(
                onPressed: _noop,
                size: 'sm',
                variant: 'outline',
                child: Icon(Icons.remove, size: 16)),
          ],
        ),
      ),
    ].className('flex flex-col');
  }
}

// ─── Card ───

class _CardShowcase extends StatelessWidget {
  const _CardShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default Card',
        description: 'A simple card with title, description, and action.',
        child: ShadcnCard(
          className: 'w-[400px]',
          child: [
            Text('Card Title')
                .className('text-base font-semibold text-foreground'),
            Text('Card description with some supporting text.')
                .className('text-sm text-muted-foreground mt-1'),
            ShadcnButton(
                    onPressed: _noop,
                    variant: 'outline',
                    size: 'sm',
                    className: 'mt-3',
                    child: Text('Learn more')),
          ].className('flex flex-col items-start'),
        ),
      ),
      _ShowcaseSection(
        title: 'Notification Card',
        description: 'A card styled for notifications.',
        child: ShadcnCard(
          className: 'w-[400px]',
          child: [
            [
              Icon(Icons.notifications_outlined, size: 18)
                  .className('text-foreground'),
              Text('Notifications')
                  .className('text-sm font-semibold text-foreground ml-2'),
            ].className('flex flex-row items-center'),
            Text('You have 3 unread messages.')
                .className('text-sm text-muted-foreground mt-2'),
          ].className('flex flex-col items-start'),
        ),
      ),
    ].className('flex flex-col');
  }
}

// ─── Checkbox ───

class _CheckboxShowcase extends StatefulWidget {
  const _CheckboxShowcase();

  @override
  State<_CheckboxShowcase> createState() => _CheckboxShowcaseState();
}

class _CheckboxShowcaseState extends State<_CheckboxShowcase> {
  bool checked1 = false;
  bool checked2 = true;
  bool checked3 = false;

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default',
        child: ShadcnCheckbox(
          value: checked1,
          label: 'Accept terms and conditions',
          onChanged: (v) => setState(() => checked1 = v),
        ),
      ),
      _ShowcaseSection(
        title: 'Checked by Default',
        child: ShadcnCheckbox(
          value: checked2,
          label: 'Show notifications',
          onChanged: (v) => setState(() => checked2 = v),
        ),
      ),
      _ShowcaseSection(
        title: 'With Badge',
        child: [
          ShadcnCheckbox(
            value: checked3,
            label: 'Feature flag',
            onChanged: (v) => setState(() => checked3 = v),
          ),
          ShadcnBadge(
            variant: checked3 ? 'default' : 'secondary',
            className: 'ml-3',
            child: Text(checked3 ? 'Enabled' : 'Disabled'),
          ),
        ].className('flex flex-row items-center'),
      ),
    ].className('flex flex-col');
  }
}

// ─── Dialog ───

class _DialogShowcase extends StatelessWidget {
  const _DialogShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Alert Dialog',
        description:
            'A modal dialog that interrupts the user with important content.',
        child: Builder(
          builder: (ctx) => ShadcnButton(
            onPressed: () {
              ShadcnDialog.show(
                ctx,
                title: const Text('Are you absolutely sure?'),
                description: const Text('This action cannot be undone.'),
                content: const Text(
                    'This will permanently delete your account and remove your data from our servers.'),
                confirmLabel: 'Continue',
                cancelLabel: 'Cancel',
              );
            },
            variant: 'outline',
            child: const Text('Open Dialog'),
          ),
        ),
      ),
    ].className('flex flex-col');
  }
}

// ─── Dropdown Menu ───

class _DropdownMenuShowcase extends StatelessWidget {
  const _DropdownMenuShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default',
        description: 'A dropdown menu with actions.',
        child: ShadcnDropdownMenu(
          trigger: ShadcnButton(
            onPressed: _noop,
            variant: 'outline',
            child: [
              const Text('Options'),
              const Icon(Icons.keyboard_arrow_down, size: 16),
            ].className('flex flex-row items-center gap-1'),
          ),
          items: const [
            ShadcnDropdownItem(label: 'Profile', onTap: _noop),
            ShadcnDropdownItem(label: 'Settings', onTap: _noop),
            ShadcnDropdownItem(label: 'Sign out', onTap: _noop),
          ],
        ),
      ),
    ].className('flex flex-col');
  }
}

// ─── Input ───

class _InputShowcase extends StatelessWidget {
  const _InputShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Text',
        child: ShadcnInput(hintText: 'Enter text...', type: 'text', className: 'w-[360px]'),
      ),
      _ShowcaseSection(
        title: 'Email',
        child: ShadcnInput(hintText: 'name@example.com', type: 'email', className: 'w-[360px]'),
      ),
      _ShowcaseSection(
        title: 'Password',
        child: ShadcnInput(hintText: 'Password', type: 'password', className: 'w-[360px]'),
      ),
      _ShowcaseSection(
        title: 'Number',
        child: ShadcnInput(hintText: '0', type: 'number', className: 'w-[360px]'),
      ),
      _ShowcaseSection(
        title: 'Phone',
        child: ShadcnInput(hintText: '+1 (555) 000-0000', type: 'tel', className: 'w-[360px]'),
      ),
      _ShowcaseSection(
        title: 'URL',
        child: ShadcnInput(hintText: 'https://...', type: 'url', className: 'w-[360px]'),
      ),
      _ShowcaseSection(
        title: 'File',
        child: ShadcnInput(
          hintText: 'Choose file...',
          type: 'file',
          accept: 'image/*',
          onFilesSelected: (files) {},
          className: 'w-[360px]',
        ),
      ),
    ].className('flex flex-col');
  }
}

// ─── Input Group ───

class _InputGroupShowcase extends StatelessWidget {
  const _InputGroupShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Search with Icon',
        description:
            'Input with leading icon and trailing keyboard shortcut.',
        child: InputGroup(
          className: 'w-[360px]',
          children: [
            InputGroupAddon(children: [Icon(Icons.search, size: 16)]),
            InputGroupInput(hintText: 'Search...'),
            InputGroupAddon(
              align: InputGroupAddonAlign.inlineEnd,
              children: [Text('⌘K')],
            ),
          ],
        ),
      ),
      _ShowcaseSection(
        title: 'URL Prefix',
        description: 'Input with a static text prefix.',
        child: InputGroup(
          className: 'w-[360px]',
          children: [
            InputGroupAddon(children: [Text('https://')]),
            InputGroupInput(hintText: 'example.com'),
          ],
        ),
      ),
      _ShowcaseSection(
        title: 'With Button',
        description: 'Input with an inline action button.',
        child: InputGroup(
          className: 'w-[360px]',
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
      ),
    ].className('flex flex-col');
  }
}

// ─── Radio Group ───

class _RadioGroupShowcase extends StatefulWidget {
  const _RadioGroupShowcase();

  @override
  State<_RadioGroupShowcase> createState() => _RadioGroupShowcaseState();
}

class _RadioGroupShowcaseState extends State<_RadioGroupShowcase> {
  String plan = 'starter';

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default',
        description: 'A group of radio buttons for single selection.',
        child: ShadcnRadioGroup<String>(
          value: plan,
          onChanged: (v) => setState(() => plan = v ?? plan),
          options: const [
            ShadcnRadioOption(value: 'starter', label: 'Starter'),
            ShadcnRadioOption(value: 'pro', label: 'Pro'),
            ShadcnRadioOption(value: 'enterprise', label: 'Enterprise'),
          ],
        ),
      ),
      _ShowcaseSection(
        title: 'Selected Value',
        child: ShadcnBadge(
          variant: 'secondary',
          child: Text('Selected: $plan'),
        ),
      ),
    ].className('flex flex-col');
  }
}

// ─── Select ───

class _SelectShowcase extends StatefulWidget {
  const _SelectShowcase();

  @override
  State<_SelectShowcase> createState() => _SelectShowcaseState();
}

class _SelectShowcaseState extends State<_SelectShowcase> {
  String value = 'react';

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default',
        description:
            'A dropdown select for choosing from a list of options.',
        child: ShadcnSelect<String>(
          value: value,
          onChanged: (v) => setState(() => value = v ?? value),
          hint: 'Select a framework',
          items: const [
            DropdownMenuItem(value: 'react', child: Text('React')),
            DropdownMenuItem(value: 'vue', child: Text('Vue')),
            DropdownMenuItem(value: 'angular', child: Text('Angular')),
            DropdownMenuItem(value: 'svelte', child: Text('Svelte')),
            DropdownMenuItem(value: 'flutter', child: Text('Flutter')),
          ],
        ).className('w-[280px]'),
      ),
    ].className('flex flex-col');
  }
}

// ─── Switch ───

class _SwitchShowcase extends StatefulWidget {
  const _SwitchShowcase();

  @override
  State<_SwitchShowcase> createState() => _SwitchShowcaseState();
}

class _SwitchShowcaseState extends State<_SwitchShowcase> {
  bool airplane = false;
  bool bluetooth = true;

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default',
        description: 'Toggle switches for boolean settings.',
        child: [
          ShadcnSwitch(
            value: airplane,
            onChanged: (v) => setState(() => airplane = v),
            label: 'Airplane Mode',
          ),
          ShadcnSwitch(
            value: bluetooth,
            onChanged: (v) => setState(() => bluetooth = v),
            label: 'Bluetooth',
          ),
        ].className('flex flex-col gap-3'),
      ),
    ].className('flex flex-col');
  }
}

// ─── Tabs ───

class _TabsShowcase extends StatelessWidget {
  const _TabsShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default',
        description: 'Tab panels for switching between views.',
        child: ShadcnTabs(
          tabs: [
            ShadcnTabItem(
              label: 'Account',
              child: [
                Text('Make changes to your account here.')
                    .className('text-sm text-muted-foreground'),
                ShadcnInput(hintText: 'Display name', type: 'text', className: 'w-80 mt-3'),
              ].className('flex flex-col items-start p-4'),
            ),
            ShadcnTabItem(
              label: 'Password',
              child: [
                Text('Change your password here.')
                    .className('text-sm text-muted-foreground'),
                ShadcnInput(hintText: 'Current password', type: 'password', className: 'w-80 mt-3'),
              ].className('flex flex-col items-start p-4'),
            ),
          ],
        ).className('w-[480px]'),
      ),
    ].className('flex flex-col');
  }
}

// ─── Textarea ───

class _TextareaShowcase extends StatelessWidget {
  const _TextareaShowcase();

  @override
  Widget build(BuildContext context) {
    return [
      _ShowcaseSection(
        title: 'Default',
        description: 'A multi-line text input.',
        child: ShadcnTextarea(hintText: 'Type your message here.', className: 'w-[480px]'),
      ),
      _ShowcaseSection(
        title: 'With Label',
        child: [
          Text('Your message')
              .className('text-sm font-medium text-foreground'),
          ShadcnTextarea(hintText: 'Tell us what you think...', className: 'mt-1.5'),
        ].className('flex flex-col w-[480px]'),
      ),
    ].className('flex flex-col');
  }
}
