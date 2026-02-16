import 'package:shadcn_flutter/src/plugin/shadcn_utilities_plugin.dart';

bool _installed = false;

void installShadcnFlutter() {
  if (_installed) return;
  ShadcnUtilitiesPlugin.install();
  _installed = true;
}

void resetShadcnFlutterForTest() {
  _installed = false;
}
