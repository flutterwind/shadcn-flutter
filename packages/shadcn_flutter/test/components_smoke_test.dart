import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

void main() {
  testWidgets('core components render in tree', (tester) async {
    await tester.pumpWidget(
      FlutterWind(
        home: ShadcnTheme(
          data: ShadcnThemeData.light(),
          child: Scaffold(
            body: Column(
              children: [
                ShadcnButton(onPressed: () {}, child: const Text('Button')),
                const ShadcnInput(hintText: 'Input'),
                const ShadcnTextarea(hintText: 'Textarea'),
                const ShadcnCard(child: Text('Card')),
                const ShadcnBadge(child: Text('Badge')),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Button'), findsOneWidget);
    expect(find.text('Card'), findsOneWidget);
    expect(find.text('Badge'), findsOneWidget);
  });
}
