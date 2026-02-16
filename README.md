<div align="center">
<p align="center">
  <a href="https://shadcn-flutter.brighthustle.in" target="_blank">
    <h1 align="center">shadcn-flutter</h1>
  </a>
</p>

<p align="center">
  Beautifully designed, accessible Flutter components — inspired by <a href="https://ui.shadcn.com">shadcn/ui</a>, powered by <a href="https://flutterwind.brighthustle.in">Flutterwind</a>.
</p>

<p align="center">
<a href="https://pub.dev/packages/shadcn_flutter"><img src="https://img.shields.io/pub/v/shadcn_flutter.svg" alt="Pub"></a>
<a href="https://github.com/flutterwind/shadcn-flutter"><img src="https://img.shields.io/github/stars/flutterwind/shadcn-flutter.svg?style=flat&logo=github&colorB=deeppink&label=stars" alt="Star on Github"></a>
<a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/license-MIT-purple.svg" alt="License: MIT"></a>
<a href="https://flutter.dev"><img src="https://img.shields.io/badge/flutter-website-deepskyblue.svg" alt="Flutter Website"></a>
</p>

</div>
<br />

# About

[shadcn/ui](https://ui.shadcn.com) is one of the most popular component systems in the React ecosystem. **shadcn-flutter** brings the same design philosophy to Flutter — beautifully styled, composable components that you own and customize.

Every component is styled using [Flutterwind](https://flutterwind.brighthustle.in) — a Tailwind CSS utility engine for Flutter — so you get the full power of utility-class styling right in your Dart code.

shadcn-flutter is **not** a theme. It's a collection of re-usable components built with Flutterwind that you can copy, paste, and adapt into your apps.

## Installation

Add both packages to your `pubspec.yaml`:

```yaml
dependencies:
  shadcn_flutter:
    git:
      url: https://github.com/flutterwind/shadcn-flutter.git
      path: packages/shadcn_flutter
  flutterwind_core: ^0.0.9
```

Then wrap your app:

```dart
import 'package:shadcn_flutter/shadcn_flutter.dart';

void main() {
  runApp(
    ShadcnFlutterApp(
      themeMode: ThemeMode.system,
      home: const HomePage(),
    ),
  );
}
```

For detailed setup instructions, see the [installation guide](https://shadcn-flutter.brighthustle.in/getting-started/installation).

## Components

14 production-ready components, each with variant support and full Flutterwind styling:

| Component | Variants / Features |
|-----------|-------------------|
| **Button** | `default` · `secondary` · `destructive` · `outline` · `ghost` · `link` — 8 sizes |
| **Badge** | `default` · `secondary` · `destructive` · `outline` |
| **Card** | Header, content, footer slots |
| **Input** | `text` · `email` · `password` · `number` · `tel` · `url` · `search` · `file` |
| **Textarea** | Auto-resize, min/max lines |
| **Checkbox** | Controlled, with label |
| **Switch** | Controlled, with label |
| **Select** | Generic `Select<T>` with dropdown |
| **RadioGroup** | Generic `RadioGroup<T>` with options |
| **Dialog** | Modal with title, description, actions |
| **DropdownMenu** | Trigger-based popup menu |
| **Tabs** | Index-based tab switching |
| **InputGroup** | Addons, buttons, text, input, textarea sub-components |
| **ButtonGroup** | Horizontal/vertical, separators, nesting |

## Theming

shadcn-flutter ships with a complete design-token system via `ShadcnThemeData`:

```dart
ShadcnFlutterApp(
  lightTheme: ShadcnThemeData(
    primary: Color(0xFF2563EB),
    primaryForeground: Color(0xFFFFFFFF),
    secondary: Color(0xFFF1F5F9),
    // ... full token set
  ),
  darkTheme: ShadcnThemeData.dark(),
  themeMode: ThemeMode.system,
  home: const HomePage(),
)
```

Access tokens anywhere with `ShadcnTheme.of(context)`. Dark mode works out of the box.

## Styling with className

Every component accepts a `className` prop with Flutterwind utility classes:

```dart
ShadcnButton(
  className: 'bg-blue-600 hover:bg-blue-700 text-white rounded-lg px-6',
  onPressed: () {},
  child: Text('Custom Button'),
)
```

Supports variants like `hover:`, `focus-visible:`, `dark:`, `disabled:`, and the full Tailwind utility set. You can also use [CVA (Class Variance Authority)](https://shadcn-flutter.brighthustle.in/reference/cva) to build your own variant-driven components.

## Features

- **14 components** — buttons, inputs, cards, dialogs, tabs, and more
- **Variant system** — every component supports named variants and sizes
- **CVA (Class Variance Authority)** — build custom variant-driven components with `cva()`
- **Full Flutterwind support** — style any component with Tailwind CSS utility classes
- **Design tokens** — `ShadcnThemeData` with color, radius, and spacing tokens
- **Dark mode** — automatic theme switching with `ThemeMode.system`
- **Focus rings** — accessible `focus-visible:` ring styling on interactive components
- **File input** — native file picker with `type: 'file'` on `ShadcnInput`
- **Input groups** — composable input addons, buttons, and text
- **Button groups** — horizontal/vertical grouping with separators and nesting
- **Works on all platforms** — iOS, Android, Web, macOS, Windows, Linux

## Packages

| Package | Description |
|---------|-------------|
| `packages/shadcn_flutter` | Core UI component library |
| `packages/shadcn_flutter_cli` | CLI for `init`, `list`, `add` commands |
| `examples/showcase_app` | Live component showcase app |

## Quick Start

```bash
# Clone the repo
git clone https://github.com/flutterwind/shadcn-flutter.git
cd shadcn-flutter

# Install dependencies
cd packages/shadcn_flutter && flutter pub get
cd ../shadcn_flutter_cli && dart pub get

# Run the showcase app
cd ../../examples/showcase_app && flutter run
```

## Contribution

Contributions are welcome! Please open an issue or submit a pull request on [GitHub](https://github.com/flutterwind/shadcn-flutter).

## Documentation

Learn more on [our website and docs](https://shadcn.brighthustle.in).
