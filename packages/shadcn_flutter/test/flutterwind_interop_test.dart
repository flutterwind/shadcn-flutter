import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterwind_core/flutterwind.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

void main() {
  testWidgets('shadcn components and flutterwind utilities coexist', (
    tester,
  ) async {
    installShadcnFlutter();

    await tester.pumpWidget(
      FlutterWind(
        home: ShadcnTheme(
          data: ShadcnThemeData.light(),
          child: Scaffold(
            body: Column(
              children: [
                Text('Utility text').className('text-lg font-bold'),
                ShadcnButton(
                  onPressed: () {},
                  child: const Text('Shadcn button'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Utility text'), findsOneWidget);
    expect(find.text('Shadcn button'), findsOneWidget);
  });
}
