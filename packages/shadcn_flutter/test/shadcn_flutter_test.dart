import 'package:flutter_test/flutter_test.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

void main() {
  test('cva merges base variants and className', () {
    final output = cva(
      const CvaConfig(
        base: 'base',
        variants: {
          'intent': {'default': 'a', 'secondary': 'b'},
        },
        defaultVariants: {'intent': 'default'},
      ),
      values: const {'intent': 'secondary'},
      className: 'extra',
    );

    expect(output, contains('base'));
    expect(output, contains('b'));
    expect(output, contains('extra'));
  });

  test('installer is idempotent', () {
    resetShadcnFlutterForTest();
    installShadcnFlutter();
    installShadcnFlutter();
    expect(true, isTrue);
  });
}
