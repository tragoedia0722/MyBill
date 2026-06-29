import 'package:flutter/material.dart';

import '../features/bills/ui/bills_page.dart';
import 'not_found_page.dart';

abstract final class AppRoutes {
  static const bills = '/';
}

abstract final class AppRouter {
  static Route<void> onGenerateRoute(RouteSettings settings) {
    final page = switch (settings.name) {
      null || AppRoutes.bills => const BillsPage(),
      _ => const NotFoundPage(),
    };

    return MaterialPageRoute<void>(settings: settings, builder: (_) => page);
  }
}
