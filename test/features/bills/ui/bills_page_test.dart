import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_bill/features/bills/ui/bills_page.dart';

void main() {
  testWidgets('renders a scaffold for the bills feature page', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: BillsPage()));

    expect(find.byType(BillsPage), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });

  testWidgets('keeps the initial bills page visually blank', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: BillsPage()));

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));

    expect(scaffold.appBar, isNull);
    expect(scaffold.body, isNull);
    expect(scaffold.floatingActionButton, isNull);
    expect(find.byType(Text), findsNothing);
    expect(find.byType(Icon), findsNothing);
  });
}
