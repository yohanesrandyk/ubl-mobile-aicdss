# Architecture Overview

## App Identity

**aicdss_mobile** — AI Clinical Decision Support System, Flutter mobile app.  
A conversational symptom-checker that guides users through multi-turn symptom collection, returns ranked disease probabilities, and provides an education module on diseases and symptoms.

## High-Level Layer Stack

```
┌──────────────────────────────────────┐
│  UI Layer        (lib/pages/)        │
│  Shared Widgets  (lib/shared/)       │
├──────────────────────────────────────┤
│  State Layer     (lib/blocs/)        │
│  BLoC pattern — event → state        │
├──────────────────────────────────────┤
│  Service Layer   (lib/services/)     │
│  Business logic + API orchestration  │
├──────────────────────────────────────┤
│  Data Layer      (lib/core/)         │
│  Dio HTTP client + auth interceptor  │
├──────────────────────────────────────┤
│  Model Layer     (lib/models/)       │
│  json_serializable data classes      │
└──────────────────────────────────────┘
```

## Patterns & Libraries

| Concern | Solution |
|---|---|
| State management | `flutter_bloc` (BLoC pattern) |
| Dependency injection | `get_it` service locator |
| Navigation | `go_router` (ShellRoute + named routes) |
| HTTP client | `dio` with `pretty_dio_logger` |
| Serialization | `json_serializable` + `build_runner` |
| Secure storage | `flutter_secure_storage` |
| Biometric auth | `local_auth` |
| Config | `flutter_dotenv` (.env files) |
| Value equality | `equatable` |

## Entry Points

- `main.dart` — loads `.env`, initialises DI (`di.dart`), runs `App`
- `app.dart` — `MaterialApp.router` wired with `GoRouter` and top-level `BlocProvider` tree
- `di.dart` — registers all `GetIt` singletons: `ApiClient`, three services, three BLoCs

## Three BLoCs (one per domain)

| BLoC | Domain |
|---|---|
| `AuthBloc` | Session lifecycle: login, register, PIN, biometric, logout |
| `CdssBloc` | Disease & symptom catalogue with pagination |
| `AnalysisBloc` | Multi-turn symptom sessions and history |

All BLoCs are registered in `GetIt` and provided at app root via `MultiBlocProvider` in `app.dart`.

## Backend

REST API (Java Spring Boot expected). Base URL, version, and timeout come from `.env`:

```
API_BASE_URL=http://localhost:8080/openapi
API_VERSION=v1
API_TIMEOUT=30000
```

All requests go through `ApiClient` (Dio singleton) which injects the `Authorization: Bearer <token>` header from `FlutterSecureStorage`.

## Code Generation

Run after changing any `@JsonSerializable` model:

```
flutter pub run build_runner build --delete-conflicting-outputs
```

Generated files (`*.g.dart`) are excluded from linting.

## Project Status (as of 2026-05-11)

Navigation-complete prototype. All pages route correctly. Service and BLoC scaffolding is in place. Backend connectivity not yet active — requires a running Spring Boot instance at `API_BASE_URL`.
