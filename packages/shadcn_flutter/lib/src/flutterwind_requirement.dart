import 'package:flutter/widgets.dart';
import 'package:flutterwind_core/flutterwind.dart';

void ensureFlutterWind(BuildContext context) {
  assert(
    context.findAncestorWidgetOfExactType<FlutterWind>() != null,
    'shadcn_flutter components require a FlutterWind ancestor. '
    'Wrap your app with FlutterWind(...) before using shadcn components.',
  );
}

String mergeClasses(List<String?> classes) {
  return classes
      .whereType<String>()
      .where((c) => c.trim().isNotEmpty)
      .join(' ');
}
