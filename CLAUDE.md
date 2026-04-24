# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
flutter pub get            # Install dependencies
flutter run                # Run on connected device/emulator
flutter analyze            # Lint (flutter_lints)
flutter test               # Run all tests
flutter test test/path/to/test.dart  # Run a single test file
dart run build_runner build          # Regenerate freezed/code-gen files (if freezed annotations added)
flutter format lib/                  # Format code
flutter clean                        # Clean build artifacts
```

## Architecture

Retro Darts is a Flutter darts score tracker with a retro pixel art aesthetic (Press Start 2P font, custom `PixelBorder`/`PixelBoxBorder`). It has two game modes: **X01** and **Double Chase**.

**State Management**: flutter_bloc (Cubit pattern). Cubits are the primary state holders; avoid plain StatefulWidgets for business logic.

**Dependency Injection**: get_it singletons registered in `main.dart`. Each game mode has its own `GameService` singleton injected into its blocs.

**Routing**: go_router with two parallel branches from the root:
```
GameMode → x01_settings → x01_game
         → double_chase_settings → double_chase_game
```

**Models**: Plain Dart classes with hand-written `copyWith`. `freezed` is in pubspec but not currently used — no `@freezed` annotations exist yet.

### Module structure (`lib/modules/`)

- **`game_mode/`** — Entry screen for selecting X01 or Double Chase
- **`x01/`** — Complete X01 implementation (501, 301, etc.):
  - `settings/` — Player config, starting score, legs-to-win (`X01SettingsBloc`)
  - `game/` — Live gameplay: `X01GameBloc` + `X01GameState` / `X01GamePlayerState`, keypad input, score display
  - `models/` — `X01Match`, `X01Leg`, `X01Turn`, `X01Settings`
  - `services/X01GameService` — All game logic: bust detection, score calculation, checkout route lookup, undo, leg/match winner determination
- **`double_chase/`** — Double Chase mode (players score points by hitting D1→D20→Bullseye in sequence):
  - `settings/` — Player config (`DoubleChaseSettingsBloc`)
  - `game/` — Live gameplay: `DoubleChaseGameBloc` + `DoubleChaseGameState` / `DoubleChasePlayerGameState`
  - `models/` — `DoubleChaseMatch`, `DoubleChasePoint`, `DoubleType` enum (D1–D20 + Bullseye)
  - `services/DoubleChaseGameService` — Records points, advances `currentDouble`, undo

### Key invariants

- All game state mutations go through the `GameService`; blocs call service methods then emit updated state derived from the service.
- X01 bust rule: a throw is invalid if it would leave the player with ≤ 0 or exactly 1 remaining (bust adds a zero-score turn).
- `X01GameService` keeps mutable `List` state inside `X01Leg` and `X01Match` — `match.legs` and `currentLeg.turns` are mutated directly, then legs are replaced via index assignment when a leg finishes.
- Player model lives in `lib/models/player.dart` (uses `Equatable` for value equality) and is shared across all game modes.
- Checkout hints come from `lib/constants/checkout_map.dart` (180-entry map); illegal score combinations are in `lib/constants/illegal_scores.dart`.

### Shared widgets (`lib/widgets/`)

`PrimaryButton`, `CustomTextField`, `NumberStepper`, `CustomContainer`, `PlayerSettingsTable` — reusable across game modes.
