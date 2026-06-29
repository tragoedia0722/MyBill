import 'package:flutter/material.dart';

import '../ui/core/theme/app_theme.dart';
import 'router.dart';

class MyBillApp extends StatelessWidget {
  const MyBillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyBill',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
