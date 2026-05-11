# Design System

## Material 3 Theme (`lib/core/app_theme.dart`)

Both light and dark variants are defined. The app uses `MaterialApp.router` with `theme` and `darkTheme`.

| Token | Value |
|---|---|
| Primary | Teal |
| Secondary | Teal Accent |
| Error | Red |
| Typography | Material 3 defaults |
| Shape | Rounded corners throughout |

## Severity Colour Coding

Used on diagnosis results and risk badges:

| Level | Colour |
|---|---|
| Critical | Red |
| High | Orange |
| Medium | Yellow / Amber |
| Low | Green |

`AppBadge` uses these via its `variant` enum.

## Design Character

The app blends two registers intentionally:

**Playful:**
- Mascot Yor (🌱) appears on the home screen and onboarding via `YorHeader`
- Emoji-coded disease/symptom cards for quick visual scanning
- `AppChip` toggle buttons for symptom selection (pill-shaped)
- Offset drop shadows on cards

**Warm / Clinical:**
- Chat-bubble layout in `analysis_page.dart` for a conversational feel
- Step-by-step wizard for signup reduces cognitive load
- `AppDisclaimer` (dashed red box) for medical disclaimers
- Muted tones where displaying health data

## Shared Widget Cheat Sheet

See [ui.md](ui.md) for full inventory. Quick reference:

| Widget | File | When to use |
|---|---|---|
| `AppButton` | `app_button.dart` | Primary CTA |
| `AppOutlinedButton` | `app_button.dart` | Secondary action |
| `AppChip` | `app_button.dart` | Toggleable option (symptom picker) |
| `AppSocialBox` | `app_button.dart` | OAuth / social login buttons |
| `AppBadge` | `app_badge.dart` | Status/severity labels |
| `AppActionCard` | `app_card.dart` | Tappable card with icon |
| `AppInfoCard` | `app_card.dart` | Disease/symptom display card |
| `AppOptionTile` | `app_card.dart` | Settings list row |
| `AppInput` | `app_input.dart` | Form text fields |
| `AppCircleImage` | `app_circle_image.dart` | User avatars |
| `AppNumpad` | `app_numpad.dart` | PIN entry |
| `MainAppBar` | `app_bar.dart` | Standard screen header |
| `TransparentAppBar` | `app_bar.dart` | Overlay header (splash, onboarding) |
| `AppDisclaimer` | `app_text.dart` | Medical disclaimer block |
| `YorHeader` | `app_text.dart` | Mascot intro block |

## Linting & Code Style

Configured in `analysis_options.yaml`:

- Always declare return types
- Avoid `print` (use `logger` package instead)
- Prefer `const` constructors
- Prefer `final` local variables
- Single quotes for strings
- Sort constructors first in class body
- Generated files (`*.g.dart`, `*.freezed.dart`) excluded from all lint rules
