# aicdss_mobile — Claude Code Guide

AI Clinical Decision Support System — Flutter mobile app.

## Context Docs

- [.claude/context/architecture.md](.claude/context/architecture.md) — layer stack, patterns, libraries, DI, entry points
- [.claude/context/ui.md](.claude/context/ui.md) — pages, navigation routes, shared widget library
- [.claude/context/state.md](.claude/context/state.md) — BLoC events/states for Auth, Cdss, Analysis
- [.claude/context/backend.md](.claude/context/backend.md) — API endpoints, data models, auth storage, services
- [.claude/context/design-system.md](.claude/context/design-system.md) — theme tokens, severity colours, widget cheat sheet, linting

## Quick Commands

```bash
# Run app
flutter run

# Regenerate JSON serialization after model changes
flutter pub run build_runner build --delete-conflicting-outputs

# Analyze
flutter analyze

# Test
flutter test
```

## Key Conventions

- State management: BLoC only — no setState for app logic
- DI: GetIt — use `di.dart` to register new singletons
- Navigation: GoRouter `context.go()` / `context.push()` — no Navigator.push
- HTTP: all calls through `ApiClient` in services — never call Dio directly from a BLoC
- Models: add `@JsonSerializable` annotation, run `build_runner` after changes
- Logging: use `logger` package — never `print`
- Strings: single quotes
