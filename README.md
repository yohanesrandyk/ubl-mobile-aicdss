# Yor — AI CDSS Mobile

A Flutter mobile app for **Yor**, a conversational AI Clinical Decision Support System focused on digestive/gut health. Yor helps users describe symptoms, track patterns over time, and learn about gut-related conditions — with a warm, playful tone throughout.

> Not a medical diagnosis · for guidance only

---

## What it does

- **Symptom chat** — conversational flow where users tap or type answers; body map lets them pinpoint where it hurts
- **Pattern history** — reverse-chronological check-in cards with emoji severity indicators and the ability to re-run past analyses
- **Education** — topic grid (Gastritis, GERD, IBS, Diarrhea) + API-connected disease/symptom browser
- **Profile** — user stats (check-ins, streak, reads) and settings

---

## Tech stack

| Layer | Choice |
|---|---|
| Framework | Flutter (Material 3) |
| State management | `flutter_bloc` (BLoC pattern) |
| Dependency injection | `get_it` |
| Navigation | `go_router` with `ShellRoute` (bottom nav) |
| HTTP | `dio` + auth interceptor + silent token refresh |
| Auth storage | `flutter_secure_storage` |
| Serialization | `json_serializable` + `build_runner` |
| Config | `flutter_dotenv` (`.env` file) |
| Backend | Java Spring Boot REST API |

---

## Backend models

```
Disease  { id, code, name, description, created_at }
Symptom  { id, code, name, description, created_at }
```

---

## Project structure

```
lib/
├── main.dart               # entry point — loads .env, runs DI
├── app.dart                # MaterialApp.router + BlocProviders
├── di.dart                 # GetIt wiring
├── core/
│   ├── api_client.dart     # Dio + auth interceptor
│   ├── app_router.dart     # go_router routes
│   └── app_theme.dart      # Material 3 theme (light + dark)
├── models/
│   ├── user.dart           # User + AuthToken
│   └── cdss_models.dart    # Disease + Symptom
├── services/
│   ├── auth_service.dart   # login, logout, getMe
│   └── cdss_service.dart   # getDiseases, getSymptoms, etc.
├── blocs/
│   ├── auth_bloc.dart      # AuthBloc
│   └── cdss_bloc.dart      # CdssBloc
├── pages/
│   ├── splash_page.dart
│   ├── auth/
│   │   ├── signin_new_page.dart   # new user entry (playful)
│   │   ├── signin_page.dart       # returning user — Face ID / PIN / password
│   │   └── signup_page.dart       # 4-step warm onboarding
│   └── main/
│       ├── shell_page.dart        # bottom NavigationBar shell
│       ├── home_page.dart         # mascot card + symptom chips
│       ├── analysis_page.dart     # chat + body map + quick picks
│       ├── history_page.dart      # check-in card stack
│       ├── education_page.dart    # topic grid + disease/symptom browser
│       ├── detail_page.dart       # disease/symptom detail
│       └── profile_page.dart      # hero card + stats + settings
└── shared/widgets/
    ├── app_button.dart      # AppButton, AppOutlinedButton, AppChip, AppSocialBox
    ├── app_input.dart       # AppInput, AppHintField
    ├── app_card.dart        # AppActionCard, AppInfoCard, AppOptionTile
    ├── app_text.dart        # YorHeader, AppDisclaimer, AppSectionLabel, AppLinkRow, AppDividerLabel, OutlinedTextBox
    ├── app_bar.dart         # MainAppBar, TransparentAppBar
    ├── app_badge.dart       # AppBadge (success/warning/error/info)
    └── app_circle_image.dart  # url → icon → initials fallback
```

---

## Design

Three wireframe tone variants exist per screen (Clinical / Warm / Playful). The app implements a **Playful + Warm hybrid**:

- Playful: mascot Yor 🌱, emoji chips, body map, pill buttons, offset box shadows
- Warm: conversational chat bubbles, step-by-step signup, card stacks in history

---

## Running

```bash
# Create .env
cp .env.example .env

# Install deps
flutter pub get

# Generate JSON serializers
dart run build_runner build

# Run
flutter run
```

> `build_runner` is pinned to `>=2.4.0 <2.5.0` — version 2.14.x breaks `dart run build_runner build`.

---

## Routes

| Path | Page |
|---|---|
| `/` | Splash |
| `/signin-new` | New user welcome |
| `/signin` | Returning user unlock |
| `/signup` | 4-step account creation |
| `/home` | Home (shell) |
| `/analysis` | Symptom chat (shell) |
| `/history` | Check-in history (shell) |
| `/education` | Learn (shell) |
| `/education/diseases/:id` | Disease detail |
| `/education/symptoms/:id` | Symptom detail |
| `/profile` | Profile (shell) |

---

## Status

Navigation-only — pages are wired to each other but not yet connected to the backend API. Service and BLoC wiring is in place; API calls will be enabled once the backend is ready.
