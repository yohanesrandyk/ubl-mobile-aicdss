# UI Layer

## Navigation

Router: `go_router` v14.6.2 defined in `lib/core/app_router.dart`.

```
/ (splash)
├── /signin-new          SplashPage → new user welcome
├── /signin              Auth method picker
│   ├── /signin/password Password form
│   ├── /signin/pin      PIN entry
│   └── /signin/biometric Biometric unlock
├── /signup              4-step account creation
└── ShellRoute (bottom NavigationBar — 5 tabs)
    ├── /home            Dashboard
    ├── /analysis        Chat-based symptom analysis
    ├── /history         Past check-ins
    │   └── /history/:id Detail view
    ├── /education       Disease & symptom browser (2 tabs)
    │   ├── /education/diseases/:id
    │   └── /education/symptoms/:id
    └── /profile         User profile & settings
```

- `context.go()` for replacing the stack; `context.push()` for stacking
- Path parameters for resource IDs (diseases, symptoms, history entries)
- `state.extra` for passing complex objects (e.g. `UserAnalysis`) between routes
- `ShellPage` (`lib/pages/main/shell_page.dart`) renders the persistent `NavigationBar`

## Pages Inventory

### Auth Flow (`lib/pages/auth/`)

| File | Purpose |
|---|---|
| `splash_page.dart` | First screen; decides signin-new vs signin |
| `signin_new_page.dart` | Onboarding welcome for first-time users |
| `signin_page.dart` | Auth method selection (password / PIN / biometric) |
| `signin_password_page.dart` | Username + password form |
| `signin_pin_page.dart` | 6-digit PIN entry |
| `signin_biometric_page.dart` | Biometric prompt |
| `signup_page.dart` | 4-step account creation wizard |

### Main App (`lib/pages/main/`)

| File | Purpose |
|---|---|
| `shell_page.dart` | Bottom NavigationBar shell (5 tabs) |
| `home_page.dart` | Dashboard with mascot Yor and quick-start chips |
| `analysis_page.dart` | Multi-turn chat symptom checker |
| `history_page.dart` | Dismissible cards list of past analyses |
| `history_detail_page.dart` | Read-only view of a past analysis result |
| `education_page.dart` | Tabbed browser (Diseases / Symptoms), infinite scroll |
| `detail_page.dart` | Detail view for a single disease or symptom |
| `profile_page.dart` | User stats and account settings |

## Shared Widget Library (`lib/shared/widgets/`)

### `app_button.dart`
- `AppButton` — elevated primary action button
- `AppOutlinedButton` — secondary outlined button
- `AppChip` — toggle-style chip (symptom selection)
- `AppSocialBox` — social login card button

### `app_text.dart`
- `YorHeader` — mascot intro block (name + tagline)
- `AppDisclaimer` — dashed red warning box
- `AppSectionLabel` — bold section heading
- `AppLinkRow` — text row with tappable link
- `AppDividerLabel` — horizontal divider with centred label
- `OutlinedTextBox` — outlined information container

### `app_input.dart`
- `AppInput` — standard text field
- `AppHintField` — read-only hint/display field

### `app_card.dart`
- `AppActionCard` — tappable card with leading icon
- `AppInfoCard` — informational card (disease/symptom display)
- `AppOptionTile` — list tile for settings/options

### `app_bar.dart`
- `MainAppBar` — standard app bar with optional actions
- `TransparentAppBar` — overlay app bar for splash/photo backgrounds

### `app_badge.dart`
- `AppBadge` — pill badge with four variants: `success`, `warning`, `error`, `info`

### `app_circle_image.dart`
- Circular avatar with fallback chain: network URL → icon → initials

### `app_numpad.dart`
- Full-screen PIN entry numpad used by `SigninPinPage` and PIN setup in signup

## Key UX Patterns

- **Chat interface** (`analysis_page.dart`): Bubble layout, typing indicator, symptom chip selection, turn-by-turn suggestions
- **Dismissible history cards** (`history_page.dart`): Swipe-to-delete with confirmation dialog
- **Infinite scroll** (`education_page.dart`): `CdssBloc` pagination with `isLoadingMore` footer spinner
- **4-step wizard** (`signup_page.dart`): Step indicator, per-step validation, back navigation preserves state
- **Mascot Yor** (`home_page.dart`, `YorHeader`): Recurring brand character (🌱) across the app

## Design Notes

See [design-system.md](design-system.md) for colours, severity coding, and Material 3 theme configuration.
