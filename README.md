# Stress & Focus Breathing

Evidence-based Flutter app for guided breathing sessions focused on:
- Stress release
- Focus improvement

The app provides:
- visual breathing guidance (animated breathing cue)
- voice prompts (on-device TTS via `flutter_tts`)
- session controls (`Start`, `Pause`, `Resume`, `Stop`, `Restart`)
- evidence summaries and references for included breathing presets

## App Status

MVP is implemented from `PRD.md` with:
- home program selection by category
- evidence-backed preset library
- guided session engine with synchronized timer + phase transitions
- on-device voice prompts (no paid API dependency)

## Scientific Basis

This project uses an evidence-based approach and labels presets by evidence strength (`Strong`, `Moderate`, `Emerging`).

- Scientific notes and references: `docs/scientific_basis.md`
- In-app references are shown per program on the home screen (`Evidence` button)

Important:
- This app is not a medical device.
- Users should stop if they feel dizzy/uncomfortable and resume normal breathing.

## Architecture

Feature-first + clean architecture style:

```text
lib/
  app/        # app shell, routing, theme, DI entry points
  core/       # shared abstractions/utilities/constants
  features/
    home/
    breathing_programs/
    guided_session/
```

Each feature follows:

```text
feature_name/
  data/
  domain/
  presentation/
```

## Key Features (Implemented)

### 1. Home / Program Selection
- Category tabs: `Stress Release`, `Improve Focus`
- Program cards with cadence, duration, evidence level
- Evidence sheet with summaries + URLs

### 2. Guided Session
- Timer-driven phase transitions
- Current phase label + countdown
- Full session progress indicator
- Animated breathing visualizer
- Voice prompts (toggleable)

### 3. Breathing Program Catalog
- Local evidence-tagged presets
- Program cadence and duration metadata
- Safety/caution notes per program (when needed)

## Running the App

```bash
flutter pub get
flutter run
```

## Useful Commands

```bash
dart analyze
dart format lib test
make run
make analyze
make format
```

## App Name and Icon

- App display name: `Stress & Focus Breathing`
- Launcher icon source: `assets/icons/app_icon.png`
- Icon generation config: `flutter_launcher_icons.yaml`

Regenerate launcher icons:

```bash
dart run flutter_launcher_icons -f flutter_launcher_icons.yaml
```

## Main Files / Entry Points

- App entry: `lib/main.dart`
- App shell: `lib/app/app.dart`
- Routing: `lib/app/router/app_router.dart`
- Home screen: `lib/features/home/presentation/pages/home_page.dart`
- Guided session screen: `lib/features/guided_session/presentation/pages/guided_session_page.dart`
- Session engine: `lib/features/guided_session/presentation/controllers/guided_session_controller.dart`
- Breathing presets data source: `lib/features/breathing_programs/data/datasources/local_breathing_programs_data_source.dart`

## Adding a New Feature (Recommended)

Create a new feature folder manually using the current project pattern:

```text
lib/features/<feature_name>/
  data/{datasources,models,repositories}
  domain/{entities,repositories,usecases}
  presentation/{controllers,pages,widgets}
```

Then wire it into:
- route constants + route builder in `lib/app/router/app_router.dart`
- home navigation (if user-facing)
- data source / repository / use case / controller / page

## Note About `create_feature.sh`

`create_feature.sh` currently generates a **GetX + injectable** structure that does not match the app’s current implementation style (simple Flutter `ChangeNotifier` controllers and local wiring).

Use it only after updating the script, or scaffold features manually using the structure above.
