# Flutter SRP & Clean Widgets (`WidgetView` Pattern)

Companion repository for **[Single Responsibility Principle (SRP) in Flutter: Writing Clean, Scalable Widgets](https://vainshlabs.com/blog/srp-flutter-clean-widgets)** by VainshLabs.

This repository compares a monolithic Flutter `StatefulWidget` against an SRP-compliant implementation using the **`WidgetView` pattern**, extracted pure-Dart validation, dependency-injected `AuthService`, and focused sub-widgets.

## Architecture Overview

```text
lib/
├── core/
│   └── widget_view.dart                     # Generic WidgetView<TWidget, TController>
├── features/
│   ├── login_bad/
│   │   └── login_form_bad.dart              # Anti-pattern: UI + validation + auth + state in 1 file
│   └── login_good/
│       ├── data/
│       │   └── auth_service.dart            # Abstract AuthService + DemoAuthService
│       ├── domain/
│       │   ├── auth_result.dart             # Sealed AuthSuccess / AuthFailure
│       │   ├── login_credentials.dart       # Immutable credentials value object
│       │   └── login_validator.dart         # Pure Dart validation (0 Flutter imports)
│       └── presentation/
│           ├── login_form.dart              # Public StatefulWidget with DI
│           ├── login_controller.dart        # State, lifecycle, & orchestration
│           ├── login_view.dart              # Pure declarative UI (WidgetView)
│           └── widgets/
│               └── password_field.dart      # Ephemeral UI toggle sub-widget
└── main.dart                                # Side-by-side tabbed demo app
```

## Responsibilities at a Glance

| File | Single Reason to Change |
|---|---|
| `login_validator.dart` | Credential formatting and password rules |
| `auth_service.dart` | Authentication API / transport contract |
| `login_controller.dart` | Form lifecycle, loading state, and coordination |
| `login_view.dart` | Layout, spacing, typography, and Material widgets |
| `password_field.dart` | Password visibility toggle UX |

## Running Locally

```bash
flutter pub get
flutter test
flutter run
```

Demo credentials in `DemoAuthService`:
- **Email:** `dev@vainshlabs.com`
- **Password:** `clean-widgets`

## Related

- Full guide: [Single Responsibility Principle (SRP) in Flutter](https://vainshlabs.com/blog/srp-flutter-clean-widgets)
- Complete SOLID principles suite: [vainsh/Flutter_With_Solid_Principle](https://github.com/vainsh/Flutter_With_Solid_Principle)
