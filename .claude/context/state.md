# State Management

## Pattern: BLoC

All state is managed with `flutter_bloc`. Three BLoCs cover the three domains. Each BLoC is a GetIt singleton registered in `di.dart` and provided at app root in `app.dart` via `MultiBlocProvider`.

---

## AuthBloc (`lib/blocs/auth_*.dart`)

Manages user session lifecycle.

### Events

| Event | Trigger |
|---|---|
| `AuthCheckRequested` | App startup — checks stored token |
| `AuthLoginRequested` | Password login form submit |
| `AuthRegisterRequested` | Signup wizard final step |
| `AuthPinLoginRequested` | PIN entry confirmed |
| `AuthBiometricLoginRequested` | Biometric prompt result |
| `AuthLogoutRequested` | Profile page logout tap |

### States

| State | Meaning |
|---|---|
| `AuthInitial` | Not yet checked |
| `AuthLoading` | In-flight request |
| `AuthAuthenticated(user)` | Logged-in with `User` object |
| `AuthUnauthenticated` | No session |
| `AuthFailure(message)` | Error with human-readable message |

### Navigation contract

`app.dart` or `app_router.dart` listens to `AuthBloc` state and redirects:
- `AuthAuthenticated` → `/home`
- `AuthUnauthenticated` → `/signin`

---

## CdssBloc (`lib/blocs/cdss_*.dart`)

Manages disease and symptom catalogue with server-side pagination.

### Events

| Event | Trigger |
|---|---|
| `DiseasesRequested` | Education tab opened |
| `DiseasesNextPageRequested` | Scroll near bottom of disease list |
| `DiseaseRequested(id)` | Tap on a disease card |
| `SymptomsRequested` | Symptoms tab selected |
| `SymptomsNextPageRequested` | Scroll near bottom of symptom list |
| `SymptomRequested(id)` | Tap on a symptom card |

### States

| State | Meaning |
|---|---|
| `CdssLoading` | First-page fetch in progress |
| `DiseasesLoaded(items, hasMore, isLoadingMore)` | Disease list with pagination flags |
| `DiseaseLoaded(disease)` | Single disease detail |
| `SymptomsLoaded(items, hasMore, isLoadingMore)` | Symptom list with pagination flags |
| `SymptomLoaded(symptom)` | Single symptom detail |
| `CdssFailure(message)` | Error |

### Pagination

`isLoadingMore` is set when fetching page 2+ so the existing list stays visible while the footer spinner shows. `hasMore` drives infinite-scroll trigger logic in `education_page.dart`.

---

## AnalysisBloc (`lib/blocs/analysis_*.dart`)

Most complex BLoC. Orchestrates multi-turn symptom analysis sessions and history CRUD.

### Events

| Event | Trigger |
|---|---|
| `AnalysisStartSession` | "Start" button on analysis page |
| `AnalysisSubmitTurn(symptomIds)` | User confirms symptom selection for a turn |
| `AnalysisCompleteSession` | System or user ends session |
| `AnalysisQuickRun(symptomIds)` | One-shot analysis (bypasses turns) |
| `AnalysisHistoryLoad` | History tab opened |
| `AnalysisHistoryDelete(id)` | Swipe-delete on history card |
| `AnalysisReset` | Navigate away from analysis |

### States

| State | Meaning |
|---|---|
| `AnalysisInitial` | Idle |
| `AnalysisSessionStarting` | Creating session on server |
| `AnalysisSelectingSymptoms(suggested, accumulated)` | User picking symptoms for current turn |
| `AnalysisSubmittingTurn` | Sending selected symptoms |
| `AnalysisTurnResult(result)` | Server returned `TurnResult` with suggestions + candidates |
| `AnalysisCompleting` | Finishing session |
| `AnalysisDone(analysis)` | Final `UserAnalysis` result ready |
| `AnalysisHistoryLoading` | Fetching history list |
| `AnalysisHistoryLoaded(items)` | History list ready |
| `AnalysisHistoryDeleted(id)` | Optimistic delete confirmed |
| `AnalysisFailure(message)` | Error |

### Multi-turn flow

```
StartSession
  → server creates session (id)
  → state: SelectingSymptoms (full symptom list as initial suggestions)

SubmitTurn(symptomIds)
  → POST /analysis/sessions/{id}/turns
  → if result.complete == false → state: SelectingSymptoms (result.suggestedSymptoms)
  → if result.complete == true  → CompleteSession auto-triggered

CompleteSession
  → POST /analysis/sessions/{id}/complete
  → state: Done(UserAnalysis)
```

---

## Reading State in Widgets

```dart
// Watch and rebuild on state change
BlocBuilder<AuthBloc, AuthState>(
  builder: (context, state) { ... },
)

// React to state change (e.g., navigate)
BlocListener<AnalysisBloc, AnalysisState>(
  listener: (context, state) {
    if (state is AnalysisDone) context.go('/history/${state.analysis.id}');
  },
)

// Access singleton directly (read-only, no rebuild)
context.read<CdssBloc>().add(DiseasesRequested());
```
