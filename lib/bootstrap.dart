import 'package:flutter/widgets.dart';

import 'app/di.dart';

typedef AppBuilder = Widget Function();
typedef AppRunner = void Function(Widget app);
typedef DependencyConfigurator = Future<void> Function();

Future<void> bootstrap(
  AppBuilder builder, {
  DependencyConfigurator? configure,
  AppRunner? appRunner,
}) async {
  final configureApp = configure ?? configureDependencies;
  final runApplication = appRunner ?? runApp;

  WidgetsFlutterBinding.ensureInitialized();
  await configureApp();
  runApplication(builder());
}
