# App Interfaces

This document records the small public contracts used by the current Flutter app.

## Bootstrap

Location: `lib/bootstrap.dart`

`bootstrap` is the app startup boundary. It initializes Flutter bindings, configures dependencies, builds the root widget, and runs the app.

```dart
Future<void> bootstrap(
  AppBuilder builder, {
  DependencyConfigurator? configure,
  AppRunner? appRunner,
})
```

Contracts:

- `builder` creates the root widget after dependency configuration finishes.
- `configure` defaults to `configureDependencies` from `lib/app/di.dart`.
- `appRunner` defaults to Flutter's `runApp`.
- Errors from dependency configuration or root widget construction are propagated to the caller.
- Tests may inject fake `configure` and `appRunner` callbacks to verify startup ordering without launching a real app.

## Dependency Configuration

Location: `lib/app/di.dart`

`configureDependencies` is the centralized dependency setup hook. It is currently empty because the app has no repositories, services, or state containers yet.

Future dependencies should be registered here or in feature-level setup functions called from here.

## Routing

Location: `lib/app/router.dart`

`AppRoutes` defines route names.

```dart
abstract final class AppRoutes {
  static const bills = '/';
}
```

`AppRouter.onGenerateRoute` maps route settings to pages.

Current behavior:

- `null` route name opens `BillsPage`.
- `/` opens `BillsPage`.
- Any unknown route opens `NotFoundPage`.

The project intentionally uses `MaterialApp.onGenerateRoute` while the app is a minimal single-page scaffold. The route boundary is isolated so it can be migrated to `go_router` when multi-page navigation, deep links, redirects, or authenticated routes are needed.

## Pages

Location: `lib/features/bills/ui/bills_page.dart`

`BillsPage` is the root feature page. It intentionally renders a blank `Scaffold` until product UI is defined.

Location: `lib/app/not_found_page.dart`

`NotFoundPage` renders a minimal route fallback for unknown paths.
