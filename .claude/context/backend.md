# Backend Integration

## HTTP Client

`lib/core/api_client.dart` — Dio singleton registered in GetIt.

- Base URL: `$API_BASE_URL/$API_VERSION` (from `.env`)
- Timeout: `API_TIMEOUT` ms (default 30 000)
- Interceptors: `AuthInterceptor` (injects Bearer token), `PrettyDioLogger` (debug logging)
- Token source: `FlutterSecureStorage` key `auth_token`
- Token refresh: interceptor silently refreshes on 401 and retries the original request

## Environment Config (`.env`)

```
API_BASE_URL=http://localhost:8080/openapi
API_VERSION=v1
API_TIMEOUT=30000
APP_ENV=development
```

Copy `.env.example` and edit before running. Loaded by `flutter_dotenv` in `main.dart` before `runApp`.

## API Endpoints

### Auth (`AuthService`)

| Method | Path | Purpose |
|---|---|---|
| POST | `/auth/login` | Username + password login → `AuthToken` |
| POST | `/users` | Register new account → `User` |
| GET | `/users/me` | Fetch current user profile |

### CDSS Catalogue (`CdssService`)

| Method | Path | Purpose |
|---|---|---|
| GET | `/diseases` | Paginated disease list |
| GET | `/diseases/{id}` | Single disease detail |
| GET | `/symptoms` | Paginated symptom list |
| GET | `/symptoms/{id}` | Single symptom detail |

Pagination query params: `page` (0-indexed), `size` (default 20).

### Analysis (`AnalysisService`)

| Method | Path | Purpose |
|---|---|---|
| POST | `/analysis/sessions` | Create new session → `AnalysisSession` |
| POST | `/analysis/sessions/{id}/turns` | Submit symptom IDs for a turn → `TurnResult` |
| POST | `/analysis/sessions/{id}/complete` | Finalise session → `UserAnalysis` |
| GET | `/analysis/sessions` | List all sessions |
| GET | `/analysis/sessions/{id}` | Get session detail |
| GET | `/analysis` | Analysis history list → `List<UserAnalysis>` |
| DELETE | `/analysis/{id}` | Delete an analysis record |

## Standard Response Envelope

All responses unwrap a `data` field:

```json
{ "data": { /* payload */ } }
```

Services extract `response.data['data']` before deserialising.

## Data Models (`lib/models/`)

All models use `@JsonSerializable`. Run `build_runner` after editing them.

### `user.dart`

```dart
User {
  int id
  String username
  String email
  String? gender
  DateTime? dateOfBirth
  double? height
  double? weight
  String? bloodType
  String? allergies
  String? chronicConditions
  String? smokingStatus
  String? activityLevel
}

AuthToken { String token }
```

### `cdss_models.dart`

```dart
Disease { int id, String name, String? description, DateTime? createdAt }
Symptom { int id, String name, String? description, DateTime? createdAt }
PagedResult<T> { List<T> items, int page, int totalPages, bool last }
```

### `analysis_models.dart`

```dart
DiagnosisResult {
  int diseaseId
  String diseaseName
  List<int> symptomIds
  double probability
}

UserAnalysis {
  int id, int userId, int? sessionId
  List<int> symptomIds
  List<DiagnosisResult> results
  String topDiseaseName
  double topProbability
  DateTime? createdAt
}

AnalysisSession {
  int id, int userId
  String status          // "active" | "completed"
  List<int> accumulatedSymptomIds
  List<TurnSummary> turns
  DateTime createdAt, DateTime? updatedAt
}

TurnResult {
  int sessionId, int turnNumber
  List<int> accumulatedSymptomIds
  List<DiagnosisResult> candidateDiseases
  List<SuggestedSymptom> suggestedSymptoms
  bool complete
  String message
}

SuggestedSymptom { int id, String name, String? description }
```

## Auth Storage

| Key | Storage | Value |
|---|---|---|
| `auth_token` | `FlutterSecureStorage` | Bearer token string |
| `user_pin` | `FlutterSecureStorage` | Hashed PIN |
| `biometric_enabled` | `SharedPreferences` | bool |

## Service Layer (`lib/services/`)

Services are plain Dart classes (no state). They receive `ApiClient` via constructor injection from GetIt.

| File | Responsibility |
|---|---|
| `auth_service.dart` | Login, register, PIN setup/verify, biometric auth, token persistence |
| `cdss_service.dart` | Fetch paginated diseases/symptoms, fetch single records |
| `analysis_service.dart` | Create/manage sessions, submit turns, fetch and delete history |

Services are the only layer that calls `ApiClient`. BLoCs call services; services call `ApiClient`.
