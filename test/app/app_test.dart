import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_bill/app/app.dart';
import 'package:my_bill/features/bills/ui/bills_page.dart';

void main() {
  testWidgets('renders the blank bills page at the root route', (tester) async {
    await tester.pumpWidget(const MyBillApp());

    expect(find.byType(BillsPage), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });

  testWidgets('configures the root material app shell', (tester) async {
    await tester.pumpWidget(const MyBillApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));

    expect(app.title, 'MyBill');
    expect(app.debugShowCheckedModeBanner, isFalse);
    expect(app.theme?.useMaterial3, isTrue);
    expect(app.onGenerateRoute, isNotNull);
  });
}
