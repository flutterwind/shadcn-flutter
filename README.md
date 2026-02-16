# shadcn_flutter workspace

Monorepo for a shadcn/ui-inspired Flutter ecosystem powered by
`flutterwind_core: 0.0.9`.

## Packages

- `packages/shadcn_flutter`: UI component library (Core 12)
- `packages/shadcn_flutter_cli`: CLI for `init`, `list`, `add`

## Example

- `examples/showcase_app`: live component showcase app

## FlutterWind + shadcn_flutter

`shadcn_flutter` is designed to run alongside `flutterwind_core` and requires
`FlutterWind` in the app tree.
Use both when you want:

- shadcn-style components from `shadcn_flutter`
- utility-class styling via `.className(...)` from `flutterwind_core`

## Quick start

```bash
cd packages/shadcn_flutter
flutter pub get

cd ../shadcn_flutter_cli
dart pub get
```
