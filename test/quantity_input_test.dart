import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoot_book/core/widgets/inputs/quantity_input.dart';

void main() {
  testWidgets('accepts digits only and normalizes quantities below one', (
    tester,
  ) async {
    var quantity = 2;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => QuantityInput(
              quantity: quantity,
              onChanged: (value) => setState(() => quantity = value),
            ),
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '12x4');
    await tester.pump();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '124',
    );
    expect(quantity, 124);

    await tester.enterText(find.byType(TextField), '0');
    await tester.tap(find.text('Quantity'));
    await tester.pump();

    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '1',
    );
    expect(quantity, 1);
  });

  testWidgets('limits typed and stepped quantities to 999', (tester) async {
    var quantity = 999;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => QuantityInput(
              quantity: quantity,
              onChanged: (value) => setState(() => quantity = value),
            ),
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), '9999');
    await tester.pump();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '999',
    );
    expect(quantity, 999);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(quantity, 999);
  });
}
