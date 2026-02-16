import 'dart:io';

import 'package:shadcn_flutter_cli/shadcn_flutter_cli.dart';

Future<void> main(List<String> arguments) async {
  final exitCodeValue = await runCli(arguments);
  exit(exitCodeValue);
}
