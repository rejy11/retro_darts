# Double Chase Restart Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Wire up the existing AppBar restart button in `DoubleChaseGameScreen` so it resets the current game in-place with the same players.

**Architecture:** Add a `restart()` method to `DoubleChaseGameBloc` (calls `service.startNewGame` with the current players, emits fresh state), then implement the empty `_showRestartDialog` stub in the screen using `createAlertDialog` — matching the X01 pattern exactly.

**Tech Stack:** Flutter, flutter_bloc (Cubit), go_router

---

## File Map

| File | Action |
|------|--------|
| `lib/modules/double_chase/game/double_chase_game_bloc.dart` | Modify — add `restart()` |
| `lib/modules/double_chase/game/double_chase_game_screen.dart` | Modify — implement `_showRestartDialog` |
| `test/modules/double_chase/game/double_chase_game_bloc_test.dart` | Create — bloc unit tests |

---

### Task 1: Test and implement `DoubleChaseGameBloc.restart()`

**Files:**
- Create: `test/modules/double_chase/game/double_chase_game_bloc_test.dart`
- Modify: `lib/modules/double_chase/game/double_chase_game_bloc.dart`

- [ ] **Step 1: Write the failing test**

Create `test/modules/double_chase/game/double_chase_game_bloc_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_bloc.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';

void main() {
  late DoubleChaseGameService service;
  late DoubleChaseGameBloc bloc;
  late Player alice;
  late Player bob;

  setUp(() {
    service = DoubleChaseGameService();
    alice = const Player(id: 1, name: 'Alice');
    bob = const Player(id: 2, name: 'Bob');
    service.startNewGame([alice, bob]);
    bloc = DoubleChaseGameBloc(service);
  });

  tearDown(() => bloc.close());

  group('restart', () {
    test('resets points and currentDouble to D1', () {
      bloc.recordPoint(alice, DoubleType.one);
      bloc.recordPoint(bob, DoubleType.two);

      bloc.restart();

      expect(bloc.state.players.map((p) => p.score), everyElement(0));
      expect(bloc.state.currentDouble, DoubleType.one);
    });

    test('keeps the same players after restart', () {
      bloc.restart();

      final names = bloc.state.players.map((p) => p.player.name).toList();
      expect(names, containsAll(['Alice', 'Bob']));
    });

    test('resets matchResult to InProgress after a completed game', () {
      // Play all 21 doubles to finish the game
      for (var i = 0; i < 21; i++) {
        bloc.recordPoint(i.isEven ? alice : bob, DoubleType.values[i]);
      }
      expect(bloc.state.matchResult, isA<Winner>());

      bloc.restart();

      expect(bloc.state.matchResult, isA<InProgress>());
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

```
flutter test test/modules/double_chase/game/double_chase_game_bloc_test.dart
```

Expected: compilation error — `restart` method does not exist on `DoubleChaseGameBloc`.

- [ ] **Step 3: Implement `restart()` in the bloc**

In `lib/modules/double_chase/game/double_chase_game_bloc.dart`, add after `undoPoint()`:

```dart
void restart() {
  service.startNewGame(service.match.players);
  emit(_stateFromService());
}
```

Full file after edit:

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_state.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_player_game_state.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';

class DoubleChaseGameBloc extends Cubit<DoubleChaseGameState> {
  DoubleChaseGameBloc(this.service)
    : super(
        DoubleChaseGameState(
          players: service.match.players
              .map((p) => DoubleChasePlayerGameState(player: p, score: 0))
              .toList(),
          currentDouble: service.match.currentDouble,
          matchResult: service.matchResult,
        ),
      );

  late final DoubleChaseGameService service;

  void recordPoint(Player player, DoubleType double) {
    service.recordPoint(player, double);
    emit(_stateFromService());
  }

  void undoPoint() {
    service.undoPoint();
    emit(_stateFromService());
  }

  void restart() {
    service.startNewGame(service.match.players);
    emit(_stateFromService());
  }

  DoubleChaseGameState _stateFromService() => DoubleChaseGameState(
    players: _playerStatesFromService(),
    currentDouble: service.match.currentDouble,
    matchResult: service.matchResult,
  );

  List<DoubleChasePlayerGameState> _playerStatesFromService() {
    return service.match.players.map((player) {
      final score = service.match.points
          .where((point) => point.player == player)
          .length;
      return DoubleChasePlayerGameState(player: player, score: score);
    }).toList();
  }
}
```

- [ ] **Step 4: Run tests to verify they pass**

```
flutter test test/modules/double_chase/game/double_chase_game_bloc_test.dart
```

Expected: All 3 tests PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/modules/double_chase/game/double_chase_game_bloc.dart test/modules/double_chase/game/double_chase_game_bloc_test.dart
git commit -m "feat: add restart() to DoubleChaseGameBloc"
```

---

### Task 2: Implement `_showRestartDialog` in the game screen

**Files:**
- Modify: `lib/modules/double_chase/game/double_chase_game_screen.dart`

- [ ] **Step 1: Implement `_showRestartDialog`**

Replace the empty stub at the bottom of `double_chase_game_screen.dart`:

```dart
// Before (stub):
void _showRestartDialog(BuildContext context) {}

// After:
void _showRestartDialog(BuildContext context) => showDialog(
  context: context,
  builder: (_) => createAlertDialog(
    titleText: 'Restart?',
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('CANCEL'),
      ),
      TextButton(
        onPressed: () {
          context.read<DoubleChaseGameBloc>().restart();
          Navigator.of(context).pop();
        },
        child: const Text('YES'),
      ),
    ],
  ),
);
```

Also add the import at the top of the file (if not already present):

```dart
import 'package:retro_darts/dialogs/custom_alert_dialog.dart';
```

- [ ] **Step 2: Run the full test suite**

```
flutter test
```

Expected: All tests PASS.

- [ ] **Step 3: Smoke test on device/emulator**

```
flutter run
```

1. Start a Double Chase game.
2. Tap the AppBar refresh icon — confirm dialog appears with CANCEL and YES.
3. Tap CANCEL — dialog dismisses, game state unchanged.
4. Tap refresh again, then YES — game resets to D1 with all scores at 0.
5. Record some points, finish the game (result dialog appears), then tap the AppBar refresh icon — confirm dialog stacks on top. Tap YES — game resets, result dialog closes.

- [ ] **Step 4: Commit**

```bash
git add lib/modules/double_chase/game/double_chase_game_screen.dart
git commit -m "feat: implement restart dialog in Double Chase game screen"
```
