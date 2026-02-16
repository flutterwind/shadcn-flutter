import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:path/path.dart' as p;

const supportedComponents = <String>[
  'button',
  'input',
  'textarea',
  'card',
  'badge',
  'dialog',
  'dropdown_menu',
  'tabs',
  'checkbox',
  'switch',
  'radio_group',
  'select',
];

ArgParser buildParser() {
  final parser = ArgParser();
  parser.addCommand('init');
  parser.addCommand('list');
  parser.addCommand('add');
  return parser;
}

Future<int> runCli(List<String> arguments, {String? cwd}) async {
  final parser = buildParser();
  final result = parser.parse(arguments);
  final command = result.command;
  final root = cwd ?? Directory.current.path;

  if (command == null) {
    stdout.writeln('Usage: shadcn_flutter_cli <init|list|add>');
    return 64;
  }

  switch (command.name) {
    case 'init':
      _initProject(root);
      return 0;
    case 'list':
      for (final component in supportedComponents) {
        stdout.writeln(component);
      }
      return 0;
    case 'add':
      final rest = command.rest;
      if (rest.isEmpty) {
        stderr.writeln('Please provide a component name.');
        return 64;
      }
      for (final name in rest) {
        if (!supportedComponents.contains(name)) {
          stderr.writeln('Unsupported component: $name');
          return 64;
        }
      }
      for (final name in rest) {
        _addComponent(root, name);
      }
      return 0;
    default:
      stderr.writeln('Unknown command: ${command.name}');
      return 64;
  }
}

void _initProject(String root) {
  final configFile = File(p.join(root, 'shadcn_flutter.json'));
  if (!configFile.existsSync()) {
    configFile.createSync(recursive: true);
    configFile.writeAsStringSync(
      const JsonEncoder.withIndent('  ').convert({
        'style': 'default',
        'theme': 'system',
        'componentsDir': 'lib/components/ui',
        'flutterwindVersion': '0.0.9',
      }),
    );
  }
  stdout.writeln('Initialized shadcn_flutter.json');
}

void _addComponent(String root, String componentName) {
  final componentsDir = Directory(p.join(root, 'lib', 'components', 'ui'));
  componentsDir.createSync(recursive: true);

  final targetFile = File(p.join(componentsDir.path, '$componentName.dart'));
  if (targetFile.existsSync()) {
    stdout.writeln('Skipped existing component: $componentName');
    return;
  }

  final source = _componentTemplate(componentName);
  targetFile.writeAsStringSync(source);
  stdout.writeln('Added component: $componentName');
}

String _componentTemplate(String componentName) {
  final className = _pascal(componentName);
  final demo = _buildDemoBody(componentName);
  return '''
import 'package:flutter/material.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

class App$className extends StatelessWidget {
  const App$className({super.key});

  @override
  Widget build(BuildContext context) {
    return $demo;
  }
}
''';
}

String _buildDemoBody(String componentName) {
  switch (componentName) {
    case 'button':
      return "ShadcnButton(onPressed: () {}, child: const Text('Button'))";
    case 'input':
      return "const ShadcnInput(hintText: 'Type here')";
    case 'textarea':
      return "const ShadcnTextarea(hintText: 'Describe your issue')";
    case 'card':
      return "const ShadcnCard(child: Text('Card content'))";
    case 'badge':
      return "const ShadcnBadge(child: Text('Badge'))";
    case 'dialog':
      return "ShadcnButton(onPressed: () { ShadcnDialog.show(context, title: const Text('Dialog'), content: const Text('Dialog body')); }, child: const Text('Open dialog'))";
    case 'dropdown_menu':
      return "ShadcnDropdownMenu(trigger: const Icon(Icons.more_horiz), items: [ShadcnDropdownItem(label: 'Edit', onTap: () {}), ShadcnDropdownItem(label: 'Delete', onTap: () {})])";
    case 'tabs':
      return "const ShadcnTabs(tabs: [ShadcnTabItem(label: 'Preview', child: Text('Preview')), ShadcnTabItem(label: 'Code', child: Text('Code'))])";
    case 'checkbox':
      return "ShadcnCheckbox(value: true, onChanged: (_) {})";
    case 'switch':
      return "ShadcnSwitch(value: true, onChanged: (_) {})";
    case 'radio_group':
      return "ShadcnRadioGroup<String>(value: 'starter', onChanged: (_) {}, options: const [ShadcnRadioOption(value: 'starter', label: 'Starter'), ShadcnRadioOption(value: 'pro', label: 'Pro')])";
    case 'select':
      return "ShadcnSelect<String>(value: 'starter', onChanged: (_) {}, items: const [DropdownMenuItem(value: 'starter', child: Text('Starter')), DropdownMenuItem(value: 'pro', child: Text('Pro'))])";
    default:
      return 'const Placeholder()';
  }
}

String _pascal(String input) {
  return input
      .split('_')
      .where((part) => part.isNotEmpty)
      .map((part) => '${part[0].toUpperCase()}${part.substring(1)}')
      .join();
}
