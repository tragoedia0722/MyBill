# AGENTS.md

本文件是给 Codex agent 及其他 AI coding agents 使用的项目工作约定。

## Flutter 架构约定

项目推荐采用 feature-first 目录组织，并在每个业务功能内按职责分层。默认只保留必要边界：UI 层和 Data 层；当业务规则复杂、多个页面复用同一流程，或 ViewModel/Controller 开始变臃肿时，再增加 Domain/use-case 层。

```text
lib/
  main.dart
  bootstrap.dart

  app/
    app.dart
    router.dart
    di.dart

  core/
    config/
    error/
    logging/
    result.dart

  ui/core/
    theme/
    widgets/
    l10n/

  features/
    auth/
      data/
        services/
        repositories/
        models/
      domain/
        models/
        use_cases/
      ui/
        login_screen.dart
        login_view_model.dart
        widgets/

    bills/
      data/
      domain/
      ui/

test/
  features/
    auth/
    bills/
```

依赖方向保持单向：

```text
View/Screen -> ViewModel/Controller/Bloc/Notifier -> UseCase(可选) -> Repository -> Service/DataSource
```

约定：

- 按业务能力拆分 `features/`，例如 `auth`、`bills`、`payments`，不要按页面类型堆到全局目录。
- Widget 只负责展示状态和转发事件，业务逻辑放在 ViewModel、Controller、Bloc 或 Notifier。
- Repository 是数据入口，负责组合数据源、缓存、错误映射和重试策略；Service/DataSource 只封装 API、本地存储或平台插件。
- Domain/use-case 层是可选层，只在业务逻辑复杂或跨多个功能复用时引入。
- 当前最小单页阶段使用 `MaterialApp.onGenerateRoute`；当出现多页面、深链、重定向或认证路由需求时，再迁移到 `go_router`。依赖注入集中放在 `app/di.dart` 或各 feature 自己的注入文件中。
- 状态管理可以使用 Provider、Riverpod、Bloc 或项目已有方案，但同一模块内必须保持一致。

参考来源：

- Flutter 官方 App Architecture: https://docs.flutter.dev/app-architecture
- Flutter 官方 State Management: https://docs.flutter.dev/data-and-backend/state-mgmt/options
- Code with Andrea Flutter Project Structure: https://codewithandrea.com/articles/flutter-project-structure/
- Very Good Ventures Flutter Architecture: https://verygood.ventures/blog/very-good-flutter-architecture
- Bloc Library Tutorials: https://bloclibrary.dev/tutorials/flutter-todos/
