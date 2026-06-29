import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_bill/bootstrap.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('configures dependencies before building and running the app', () async {
    final events = <String>[];
    Widget? capturedApp;

    await bootstrap(
      () {
        events.add('build');
        return const SizedBox();
      },
      configure: () async {
        events.add('configure');
      },
      appRunner: (app) {
        events.add('run');
        capturedApp = app;
      },
    );

    expect(events, ['configure', 'build', 'run']);
    expect(capturedApp, isA<SizedBox>());
  });

  test('awaits asynchronous dependency configuration', () async {
    final events = <String>[];
    final configureCompleter = Completer<void>();

    final bootstrapFuture = bootstrap(
      () {
        events.add('build');
        return const SizedBox();
      },
      configure: () async {
        events.add('configure.start');
        await configureCompleter.future;
        events.add('configure');
      },
      appRunner: (_) {
        events.add('run');
      },
    );

    expect(events, ['configure.start']);

    configureCompleter.complete();
    await bootstrapFuture;

    expect(events, ['configure.start', 'configure', 'build', 'run']);
  });

  test('propagates dependency configuration errors', () async {
    final error = StateError('dependency failed');
    var runnerCalled = false;

    await expectLater(
      bootstrap(
        () => const SizedBox(),
        configure: () async {
          throw error;
        },
        appRunner: (_) {
          runnerCalled = true;
        },
      ),
      throwsA(same(error)),
    );

    expect(runnerCalled, isFalse);
  });

  test('propagates app builder errors', () async {
    final error = StateError('builder failed');
    var runnerCalled = false;

    await expectLater(
      bootstrap(
        () {
          throw error;
        },
        configure: () async {},
        appRunner: (_) {
          runnerCalled = true;
        },
      ),
      throwsA(same(error)),
    );

    expect(runnerCalled, isFalse);
  });
}
