# OfflineRPGFantasy

A fully offline, **text-based fantasy RPG** for Android, focused on rich storytelling, meaningful choices, and immersive world-building.

## Project Overview

- **Language**: Kotlin 100%
- **UI Framework**: Jetpack Compose
- **Architecture**: Clean Architecture + MVVM
- **Genre**: Narrative-driven, choice-based fantasy RPG
- **Status**: Early development

### Core Features (Planned)
- Deep character creation and progression system
- Branching storylines with meaningful choices
- Inventory, crafting, and equipment systems
- Multiple locations, NPCs, and quests
- Save/Load system
- Clean, atmospheric UI (text + light graphics)
- Idle queue for all features
- Active elements that allow the user to manually progress skills by means of a minigame

## Tech Stack

- **Language**: Kotlin
- **UI**: Jetpack Compose + Material3
- **Architecture**: MVVM + Clean Architecture
- **State Management**: StateFlow + ViewModel
- **Dependency Injection**: Hilt
- **Local Storage**: Room + DataStore + Kotlinx Serialization
- **Navigation**: Jetpack Navigation Compose
- **Build Tool**: Gradle (Kotlin DSL)

## Project Structure

```bash
/app/src/main/kotlin/com/offlinerpgfantasy
├── data/
│   ├── local/           # Room DAOs, DataStore
│   ├── repository/      # Repository implementations
│   └── model/           # Data models (Character, Item, Quest, etc.)
├── domain/
│   ├── model/           # Domain models
│   ├── repository/      # Repository interfaces
│   └── usecase/         # Business logic use cases
├── ui/
│   ├── screens/         # Compose screens (MainGameScreen, CharacterScreen, etc.)
│   ├── components/      # Reusable UI components
│   ├── theme/           # Custom theme, colors, typography
│   └── navigation/      # Navigation setup
├── utils/               # Helpers and extensions
└── MainActivity.kt
```

## Scaffold Status

Initial project scaffolding is now in place for:

- VS Code workspace setup (`.vscode/tasks.json`, `.vscode/launch.json`, `.vscode/extensions.json`)
- Gradle Kotlin DSL Android app module (`:app`)
- Kotlin + Jetpack Compose starter activity
- Clean Architecture package layout placeholders under `app/src/main/kotlin/com/offlinerpgfantasy`
- Gradle wrapper (`./gradlew`) for reproducible local builds
- Flutter add-to-app module at `flutter_module/` wired into the Android host

No gameplay systems or feature logic have been implemented yet.

## Local Setup

1. Ensure Java 21 and Android SDK are installed.
2. Create a local SDK config file from the template:

```bash
cp local.properties.example local.properties
```

3. Update `sdk.dir` in `local.properties` for your machine if needed.

## Build and Debug

Build debug APK:

```bash
JAVA_HOME=$(/usr/libexec/java_home -v 21) ./gradlew :app:assembleDebug
```

From VS Code, run task:

- `Gradle: assembleDebug`
- `OfflineRPGFantasy: run app on emulator`

Optional Flutter bridge workflow (for later):

- Flutter module is already scaffolded at `flutter_module/`
- Use launch config: `Flutter: Launch module (when created)`