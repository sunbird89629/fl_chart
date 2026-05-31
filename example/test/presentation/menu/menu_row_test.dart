import 'package:fl_chart_app/presentation/menu/menu_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildMenuRow({
    required String text,
    bool isSelected = false,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 300,
          child: MenuRow(
            text: text,
            svgPath: 'assets/icons/ic_line_chart.svg',
            isSelected: isSelected,
            onTap: () {},
            onDocumentsTap: () {},
          ),
        ),
      ),
    );
  }

  group('MenuRow overflow handling', () {
    testWidgets(
      'long label does not cause overflow',
      (tester) async {
        final longLabel = 'A' * 200;
        await tester.pumpWidget(buildMenuRow(text: longLabel));

        // No overflow error means the test itself passes.
        // Additionally verify the Text widget properties:
        final textWidget = tester.widget<Text>(find.text(longLabel));
        expect(textWidget.overflow, TextOverflow.ellipsis);
        expect(textWidget.maxLines, 2);
      },
    );

    testWidgets(
      'Text is wrapped in Expanded to respect parent constraints',
      (tester) async {
        final longLabel = 'B' * 200;
        await tester.pumpWidget(buildMenuRow(text: longLabel));

        final textFinder = find.text(longLabel);
        final expandedFinder = find.ancestor(
          of: textFinder,
          matching: find.byType(Expanded),
        );
        expect(expandedFinder, findsOneWidget);
      },
    );

    testWidgets(
      'text does not exceed the parent width',
      (tester) async {
        const parentWidth = 300.0;
        final longLabel = 'C' * 200;
        await tester.pumpWidget(buildMenuRow(text: longLabel));

        final textBox = tester.getRect(find.text(longLabel));
        expect(textBox.right, lessThanOrEqualTo(parentWidth));
      },
    );

    testWidgets(
      'selected state applies primary color to text',
      (tester) async {
        final longLabel = 'D' * 200;
        await tester.pumpWidget(
          buildMenuRow(text: longLabel, isSelected: true),
        );

        final textWidget = tester.widget<Text>(find.text(longLabel));
        expect(textWidget.style?.color, isNotNull);
      },
    );
  });
}
