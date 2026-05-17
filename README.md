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
app/
./offlinerpgfantasy/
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