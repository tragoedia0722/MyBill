import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_bill/app/not_found_page.dart';
import 'package:my_bill/app/router.dart';
import 'package:my_bill/features/bills/ui/bills_page.dart';

void main() {
  testWidgets('builds the bills page for the root route', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        initialRoute: AppRoutes.bills,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );

    expect(find.byType(BillsPage), findsOneWidget);
  });

  testWidgets('builds the not found page for an unknown route', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        initialRoute: '/missing',
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );

    expect(find.byType(NotFoundPage), findsOneWidget);
    expect(find.byType(BillsPage), findsNothing);
  });

  test('handles route settings without a name', () {
    final route = AppRouter.onGenerateRoute(const RouteSettings());

    expect(route.settings.name, isNull);
    expect(route, isA<Route<void>>());
  });

  test(
    'returns a Flutter route without exposing callers to the route type',
    () {
      final route = AppRouter.onGenerateRoute(
        const RouteSettings(name: AppRoutes.bills),
      );

      expect(route, isA<Route<void>>());
    },
  );
}
