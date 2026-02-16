# shadcn_flutter

Flutter component library inspired by shadcn/ui and powered by
`flutterwind_core: 0.0.9`.

`shadcn_flutter` requires a `FlutterWind` ancestor. This is intentional:
all components are designed around FlutterWind class-string styling.

## What is included in v1

- Theme contract: `ShadcnThemeData`, `ShadcnTheme`
- Variant engine: `cva(...)` with variants/default/compound support
- Core 12 components:
  - Button, Input, Textarea, Card, Badge, Dialog, Dropdown Menu, Tabs
  - Checkbox, Switch, Radio Group, Select
- Plugin installer: `installShadcnFlutter()`

## Install

```yaml
dependencies:
  shadcn_flutter:
    path: ../packages/shadcn_flutter
```

## Required app setup

```dart
import 'package:flutter/material.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadcnFlutterApp(
      home: Scaffold(
        body: Center(
          child: ShadcnButton(
            onPressed: () {},
            child: const Text('Continue'),
          ),
        ),
      ),
    );
  }
}
```

## Use with FlutterWind classes

Use shadcn components and raw utility classes side-by-side.

```yaml
dependencies:
  flutterwind_core: 0.0.9
  shadcn_flutter:
    path: ../packages/shadcn_flutter
```

```dart
import 'package:flutter/material.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

void main() {
  runApp(
    ShadcnFlutterApp(
      home: ShadcnTheme(
        data: ShadcnThemeData.light(),
        child: Scaffold(
          body: Column(
            children: [
              Text('Custom utility text').className('text-lg font-bold'),
              ShadcnButton(
                onPressed: () {},
                child: const Text('shadcn button'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
```
