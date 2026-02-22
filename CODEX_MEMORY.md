# Codex Quick Memory (Project Jump Map)

Purpose: fast orientation for future work in this repo (where to jump, what is implemented, and how to add features safely).

## Project Summary

- App: `Stress & Focus Breathing`
- Stack: Flutter / Dart
- Architecture: feature-first + clean-architecture style folders
- Current state: MVP implemented (program selection + guided session + TTS prompts)

## Quick Jump Files

### Entry + App Shell
- `lib/main.dart` - app bootstrap
- `lib/app/app.dart` - `MaterialApp` setup
- `lib/app/router/app_router.dart` - routes + route argument handling
- `lib/app/theme/app_theme.dart` - app theme

### Home Feature (program selection)
- `lib/features/home/presentation/pages/home_page.dart` - category tabs, program cards, evidence sheet
- `lib/features/home/presentation/controllers/home_controller.dart` - loads programs and filters by category

### Breathing Program Catalog (domain + local data)
- `lib/features/breathing_programs/domain/entities/breathing_program.dart` - core entities (program, phase, evidence)
- `lib/features/breathing_programs/domain/usecases/get_breathing_programs.dart` - use cases
- `lib/features/breathing_programs/data/datasources/local_breathing_programs_data_source.dart` - current preset catalog and evidence references

### Guided Session (timer engine + TTS + UI)
- `lib/features/guided_session/presentation/controllers/guided_session_controller.dart` - session timing, phase transitions, controls
- `lib/features/guided_session/domain/entities/guided_session_state.dart` - UI/session state model
- `lib/features/guided_session/presentation/pages/guided_session_page.dart` - session UI
- `lib/features/guided_session/presentation/widgets/breathing_visualizer.dart` - animated visual cue
- `lib/features/guided_session/data/datasources/flutter_tts_voice_prompt_service.dart` - on-device TTS adapter

### Science / Documentation
- `PRD.md` - product requirements
- `docs/scientific_basis.md` - evidence basis and safety note
- `README.md` - project guide

### Branding / Packaging
- `assets/icons/app_icon.png` - launcher icon source
- `flutter_launcher_icons.yaml` - icon generator config
- `android/app/src/main/AndroidManifest.xml` - Android app label + launcher icon ref
- `ios/Runner/Info.plist` - iOS display name

## Current Routes

- `/` -> Home
- `/guided-session` -> Guided session page (expects `BreathingProgram` in route arguments)

## How To Add A New Feature (Current Pattern)

Use this folder shape (manual scaffold recommended for now):

```text
lib/features/<feature_name>/
  data/
    datasources/
    models/
    repositories/
  domain/
    entities/
    repositories/
    usecases/
  presentation/
    controllers/
    pages/
    widgets/
```

Implementation order:
1. `domain/entities`
2. `domain/repositories` (contracts)
3. `domain/usecases`
4. `data/datasources`
5. `data/repositories` (implement contracts)
6. `presentation/controllers`
7. `presentation/pages/widgets`
8. route wiring in `lib/app/router/app_router.dart`
9. navigation entry from home or another feature

## Important Caveat: `create_feature.sh`

- `create_feature.sh` generates a GetX/injectable/bindings structure (`presentation/controller`, `bindings`, `source`) that does not match the current app code.
- Current app uses plain Flutter `ChangeNotifier` controllers and direct local wiring.
- Do not use `create_feature.sh` blindly unless you refactor the script first.

## Fast Commands

```bash
flutter pub get
flutter run
dart analyze
dart format lib test
dart run flutter_launcher_icons -f flutter_launcher_icons.yaml
```

## Common Next Changes (Where to Start)

### Add a new breathing preset
- Edit `lib/features/breathing_programs/data/datasources/local_breathing_programs_data_source.dart`
- Add `BreathingProgramModel` entry with:
  - category
  - phases
  - cycles
  - evidence level
  - evidence summary
  - evidence URLs

### Change session behavior (timing/controls)
- Edit `lib/features/guided_session/presentation/controllers/guided_session_controller.dart`

### Change session UI
- Edit `lib/features/guided_session/presentation/pages/guided_session_page.dart`
- Edit `lib/features/guided_session/presentation/widgets/breathing_visualizer.dart`

### Add settings persistence later
- Likely add new feature `settings/` and shared storage service under `lib/core/services/`

## Safety / Product Guardrails

- Keep claims evidence-based and conservative.
- Label inferred protocols as moderate/emerging evidence.
- Keep medical disclaimer visible in docs and app UI.
- Avoid adding unsupported “scientifically proven” claims for exact cadences without direct evidence.
