import 'dart:io';

import 'package:shadcn_flutter_cli/shadcn_flutter_cli.dart';
import 'package:test/test.dart';

void main() {
  test('contains add command', () {
    final parser = buildParser();
    expect(parser.commands.containsKey('add'), isTrue);
  });

  test('supports core 12 components', () {
    expect(supportedComponents.length, 12);
    expect(supportedComponents, contains('button'));
    expect(supportedComponents, contains('select'));
  });

  test('init creates config file', () async {
    final dir = await Directory.systemTemp.createTemp('shadcn_cli_init_');
    addTearDown(() => dir.delete(recursive: true));

    final code = await runCli(['init'], cwd: dir.path);
    expect(code, 0);
    expect(File('${dir.path}/shadcn_flutter.json').existsSync(), isTrue);
  });

  test('add writes component file', () async {
    final dir = await Directory.systemTemp.createTemp('shadcn_cli_add_');
    addTearDown(() => dir.delete(recursive: true));

    final code = await runCli(['add', 'button'], cwd: dir.path);
    expect(code, 0);
    expect(
      File('${dir.path}/lib/components/ui/button.dart').existsSync(),
      isTrue,
    );
  });
}
