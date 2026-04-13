# 🚀 <project_name>

> A scalable Flutter base source built with **Riverpod**, focusing on clean architecture, maintainability, and team productivity.

---

## ✨ Overview

This project provides a **base Flutter source** for building production-ready mobile applications.

**Goals**
- Clear separation of concerns
- Easy to scale by feature
- Consistent coding style across the team

**Tech Stack**
- Flutter
- Dart
- Riverpod (Notifier / Provider)
- Dio
- build_runner

**Supported Platforms**
- Android
- iOS

---

## 🧠 Architecture

### State Management

This project uses **Riverpod (Notifier-based)** state management.

Why Riverpod?
- Compile-safe
- Test-friendly
- Explicit data flow
- No `BuildContext` dependency

---

### Data Flow

```text
UI (Page / Widget)
        ↓
     Provider
        ↓
Controller (Notifier)
        ↓
   State (Immutable)
```
Layer Responsibilities
🎨 UI (Page / Widget)
- Responsibilities
- Render UI
- Listen to state
- Send user actions to Controller
Should NOT
- Handle business logic
- Call API directly
- Mutate state

📦 State
- Responsibilities
- Hold UI state
- Be immutable

Rules
- @immutable
- copyWith() required
- No logic inside state

🧭 Controller (Notifier)
- Responsibilities
- Handle business logic
- Update state
- Call repositories

Rules
-  No UI logic
- One controller per feature

🔌 Provider

- Responsibilities
- Dependency injection
- Connect UI ↔ Controller

```
lib/
├── app/
│   ├── base/          # Base pages, app shell
│   ├── core/          # Theme, constants, utils
│   ├── routers/       # App routing
│   └── widgets/       # Shared widgets
│
├── data/
│   ├── api/           # Dio, API services
│   ├── repository/    # Data repositories
│   └── models/        # DTO / Entities
│
├── features/
│   └── <feature_name>/
│       ├── controller/
│       ├── state/
│       ├── provider/
│       └── ui/

```

| Tool    | Version                  |
| ------- | ------------------------ |
| Flutter | >= 3.x                   |
| Dart    | >= 3.x                   |
| IDE     | VS Code / Android Studio |
| OS      | macOS / Windows          |


📦 Installation

```flutter pub get```


▶️ Run Application
```
Android
flutter run

iOS
cd ios
pod install
cd ..
flutter run
```

🧬 build_runner

Used for code generation (Freezed, JsonSerializable, etc.)

Build once
```
flutter pub run build_runner build --delete-conflicting-outputs
```

Watch mode
```
flutter pub run build_runner watch --delete-conflicting-outputs
```

🧩 Create New Feature
Naming Convention

- Feature name: snake_case
- Classes: PascalCase

Feature Structure
```
features/<feature_name>/
├── controller/
├── state/
├── provider/
└── ui/
```

🧠 VS Code Snippets
Snippet	Description
rpage	ConsumerStatefulWidget page
rcontroller	Riverpod Notifier controller
rstate	Immutable state
rprovider	NotifierProvider

Usage
- Create a file
- Type snippet prefix
- Press Tab

✅ Coding Guidelines
Do

-  Keep state immutable
-  One responsibility per file
-  Handle errors in Controller

Do Not

- Call API in UI
- Mutate state directly
- Share state across features randomly

🔮 Future Improvements

- Unit tests
- CI/CD pipeline
- Error handling standardization

📚 References
- Flutter Documentation
- Riverpod Documentation
- Internal team guidelines