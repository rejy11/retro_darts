# Double Chase Match Result Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Implement match completion detection and winner/tie determination for Double Chase, showing a result dialog at game end, and fix a latent crash when the Bullseye is recorded.

**Architecture:** A `MatchResult` sealed class (`InProgress` / `Winner` / `Tie`) is computed by the service from the list of recorded points, threaded through state, and consumed by the game screen's `BlocConsumer` listener to show the appropriate dialog.

**Tech Stack:** Flutter, flutter_bloc (Cubit), go_router, flutter_test

---

## File Map

| Action | Path | Responsibility |
|--------|------|----------------|
| Create | `lib/modules/double_chase/models/match_result.dart` | Sealed result type |
| Modify | `lib/modules/double_chase/services/double_chase_game_service.dart` | `matchResult` getter + `recordPoint` crash fix |
| Modify | `lib/modules/double_chase/game/double_chase_game_state.dart` | Add `matchResult` field |
| Modify | `lib/modules/double_chase/game/double_chase_game_bloc.dart` | Emit `matchResult` in state |
| Modify | `lib/modules/double_chase/game/double_chase_game_screen.dart` | Show result dialogs |
| Create | `test/modules/double_chase/services/double_chase_game_service_test.dart` | Unit tests for service logic |

---

## Task 1: Create `MatchResult` sealed class

**Files:**
- Create: `lib/modules/double_chase/models/match_result.dart`

- [ ] **Step 1: Create the sealed class**

Write `lib/modules/double_chase/models/match_result.dart`:

```dart
import 'package:retro_darts/models/player.dart';

sealed class MatchResult {}

class InProgress extends MatchResult {}

class Winner extends MatchResult {
  final Player player;
  Winner(this.player);
}

class Tie extends MatchResult {
  final List<Player> tiedPlayers;
  Tie(this.tiedPlayers);
}
```

- [ ] **Step 2: Verify it compiles**

Run: `flutter analyze lib/modules/double_chase/models/match_result.dart`

Expected: no issues reported.

- [ ] **Step 3: Commit**

```bash
git add lib/modules/double_chase/models/match_result.dart
git commit -m "feat: add MatchResult sealed class for Double Chase"
```

---

## Task 2: Implement `matchResult` in service + fix `recordPoint` crash (TDD)

**Files:**
- Create: `test/modules/double_chase/services/double_chase_game_service_test.dart`
- Modify: `lib/modules/double_chase/services/double_chase_game_service.dart`

- [ ] **Step 1: Create the test file**

Create the directory and write `test/modules/double_chase/services/double_chase_game_service_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';

void main() {
  late DoubleChaseGameService service;
  late Player alice;
  late Player bob;

  setUp(() {
    service = DoubleChaseGameService();
    alice = const Player(id: 1, name: 'Alice');
    bob = const Player(id: 2, name: 'Bob');
    service.startNewGame([alice, bob]);
  });

  group('matchResult', () {
    test('returns InProgress when no points have been recorded', () {
      expect(service.matchResult, isA<InProgress>());
    });

    test('returns InProgress when 20 of 21 points are recorded', () {
      for (var i = 0; i < 20; i++) {
        service.recordPoint(i.isEven ? alice : bob, DoubleType.values[i]);
      }
      expect(service.matchResult, isA<InProgress>());
    });

    test('returns Winner with the sole leader after all 21 points', () {
      // alice takes even indices (0,2,4,...,20) = 11 points
      // bob takes odd indices  (1,3,5,...,19) = 10 points
      for (var i = 0; i < 21; i++) {
        service.recordPoint(i.isEven ? alice : bob, DoubleType.values[i]);
      }
      final result = service.matchResult;
      expect(result, isA<Winner>());
      expect((result as Winner).player, alice);
    });

    test('returns Tie listing all tied players when scores are equal', () {
      final charlie = const Player(id: 3, name: 'Charlie');
      service.startNewGame([alice, bob, charlie]);
      final players = [alice, bob, charlie];
      // Each player scores 7 points (7 * 3 = 21)
      for (var i = 0; i < 21; i++) {
        service.recordPoint(players[i % 3], DoubleType.values[i]);
      }
      final result = service.matchResult;
      expect(result, isA<Tie>());
      expect(
        (result as Tie).tiedPlayers,
        containsAll([alice, bob, charlie]),
      );
    });
  });

  group('recordPoint', () {
    test('does not crash when recording the Bullseye (21st point)', () {
      for (var i = 0; i < 20; i++) {
        service.recordPoint(i.isEven ? alice : bob, DoubleType.values[i]);
      }
      expect(
        () => service.recordPoint(alice, DoubleType.bullseye),
        returnsNormally,
      );
    });
  });
}
```

- [ ] **Step 2: Run the tests to verify they fail**

Run: `flutter test test/modules/double_chase/services/double_chase_game_service_test.dart`

Expected: compile error — `matchResult` getter does not exist on `DoubleChaseGameService`.

- [ ] **Step 3: Implement `matchResult` and fix `recordPoint`**

Replace the entire contents of `lib/modules/double_chase/services/double_chase_game_service.dart`:

```dart
import 'dart:math' show max;
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/models/double_chase_match.dart';
import 'package:retro_darts/modules/double_chase/models/double_chase_point.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';

class DoubleChaseGameService {
  late DoubleChaseMatch match;

  MatchResult get matchResult {
    if (match.points.length < DoubleType.values.length) return InProgress();
    final scores = {
      for (final p in match.players)
        p: match.points.where((pt) => pt.player == p).length,
    };
    final topScore = scores.values.reduce(max);
    final leaders = scores.entries
        .where((e) => e.value == topScore)
        .map((e) => e.key)
        .toList();
    return leaders.length == 1 ? Winner(leaders.first) : Tie(leaders);
  }

  void startNewGame(List<Player> players) {
    match = DoubleChaseMatch(
      players: players,
      points: [],
      currentDouble: DoubleType.one,
    );
  }

  void recordPoint(Player player, DoubleType double) {
    match.points.add(DoubleChasePoint(player: player, double: double));
    final nextIndex = match.currentDouble.index + 1;
    if (nextIndex < DoubleType.values.length) {
      match = match.copyWith(currentDouble: DoubleType.values[nextIndex]);
    }
  }

  void undoPoint() {
    match.points.removeLast();
    match = match.copyWith(
      currentDouble: DoubleType.values[match.currentDouble.index - 1],
    );
  }
}
```

- [ ] **Step 4: Run the tests and verify they pass**

Run: `flutter test test/modules/double_chase/services/double_chase_game_service_test.dart`

Expected: all 5 tests pass.

- [ ] **Step 5: Commit**

```bash
git add lib/modules/double_chase/services/double_chase_game_service.dart
git add test/modules/double_chase/services/double_chase_game_service_test.dart
git commit -m "feat: implement matchResult getter and fix recordPoint crash"
```

---

## Task 3: Thread `matchResult` through state and bloc

**Files:**
- Modify: `lib/modules/double_chase/game/double_chase_game_state.dart`
- Modify: `lib/modules/double_chase/game/double_chase_game_bloc.dart`

- [ ] **Step 1: Add `matchResult` to state**

Replace the entire contents of `lib/modules/double_chase/game/double_chase_game_state.dart`:

```dart
import 'package:retro_darts/modules/double_chase/game/double_chase_player_game_state.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';

class DoubleChaseGameState {
  final List<DoubleChasePlayerGameState> players;
  final DoubleType currentDouble;
  final MatchResult matchResult;

  DoubleChaseGameState({
    required this.players,
    required this.currentDouble,
    required this.matchResult,
  });
}
```

- [ ] **Step 2: Update the bloc to emit `matchResult`**

Replace the entire contents of `lib/modules/double_chase/game/double_chase_game_bloc.dart`:

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:retro_darts/models/player.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_state.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_player_game_state.dart';
import 'package:retro_darts/modules/double_chase/models/double_type.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';

class DoubleChaseGameBloc extends Cubit<DoubleChaseGameState> {
  DoubleChaseGameBloc(this.service)
    : super(
        DoubleChaseGameState(
          players: service.match.players
              .map((p) => DoubleChasePlayerGameState(player: p, score: 0))
              .toList(),
          currentDouble: service.match.currentDouble,
          matchResult: InProgress(),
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

- [ ] **Step 3: Verify the app still compiles**

Run: `flutter analyze lib/modules/double_chase/`

Expected: no issues.

- [ ] **Step 4: Commit**

```bash
git add lib/modules/double_chase/game/double_chase_game_state.dart
git add lib/modules/double_chase/game/double_chase_game_bloc.dart
git commit -m "feat: thread matchResult through Double Chase state and bloc"
```

---

## Task 4: Show result dialogs on the game screen

**Files:**
- Modify: `lib/modules/double_chase/game/double_chase_game_screen.dart`

- [ ] **Step 1: Update the game screen**

Replace the entire contents of `lib/modules/double_chase/game/double_chase_game_screen.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:retro_darts/main.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_bloc.dart';
import 'package:retro_darts/modules/double_chase/game/double_chase_game_state.dart';
import 'package:retro_darts/modules/double_chase/models/match_result.dart';
import 'package:retro_darts/modules/double_chase/services/double_chase_game_service.dart';
import 'package:retro_darts/utils/spacing.dart';
import 'package:retro_darts/widgets/primary_button.dart';

class DoubleChaseGameScreen extends StatelessWidget {
  const DoubleChaseGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DoubleChaseGameBloc>(
      create: (context) => DoubleChaseGameBloc(getIt<DoubleChaseGameService>()),
      child: BlocConsumer<DoubleChaseGameBloc, DoubleChaseGameState>(
        bloc: context.read(),
        listenWhen: (previous, current) =>
            previous.matchResult is InProgress &&
            (current.matchResult is Winner || current.matchResult is Tie),
        listener: (context, state) =>
            _showResultDialog(context, state.matchResult),
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                onPressed: () => _showRestartDialog(context),
                icon: const Icon(Icons.refresh_sharp),
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(Spacing.screenPadding),
              child: Column(
                children: [
                  Text(
                    state.currentDouble.name,
                    style: TextTheme.of(context).headlineLarge,
                  ),
                  const SizedBox(height: Spacing.xl),
                  ...state.players.map(
                    (playerState) => Column(
                      children: [
                        PrimaryButton(
                          onTap: () =>
                              context.read<DoubleChaseGameBloc>().recordPoint(
                                playerState.player,
                                state.currentDouble,
                              ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  playerState.player.name,
                                  style: TextTheme.of(context).bodyLarge,
                                ),
                                const SizedBox(height: Spacing.s),
                                Text('Score: ${playerState.score}'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: Spacing.l),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showResultDialog(BuildContext context, MatchResult result) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => switch (result) {
        Winner() => AlertDialog(
          title: const Text('Winner!'),
          content: Text('${result.player.name} wins!'),
          actions: [
            TextButton(
              onPressed: () => context.goNamed('double_chase_settings'),
              child: const Text('Play Again'),
            ),
            TextButton(
              onPressed: () => context.goNamed('game_mode'),
              child: const Text('Back to Menu'),
            ),
          ],
        ),
        Tie() => AlertDialog(
          title: const Text("It's a Tie!"),
          content: Text(
            '${result.tiedPlayers.map((p) => p.name).join(' & ')} '
            'are tied — do a bull-off to decide the winner!',
          ),
          actions: [
            TextButton(
              onPressed: () => context.goNamed('double_chase_settings'),
              child: const Text('Play Again'),
            ),
            TextButton(
              onPressed: () => context.goNamed('game_mode'),
              child: const Text('Back to Menu'),
            ),
          ],
        ),
        InProgress() => const SizedBox.shrink(),
      },
    );
  }

  void _showRestartDialog(BuildContext context) {}
}
```

- [ ] **Step 2: Verify the whole app compiles cleanly**

Run: `flutter analyze lib/`

Expected: no issues.

- [ ] **Step 3: Manually test the happy path**

Run the app on a device/emulator: `flutter run`

1. Start a Double Chase game with 2 players.
2. Tap through all 21 doubles — one player per tap, alternating.
3. After the 21st tap (Bullseye), confirm the "Winner!" dialog appears with the correct player name.
4. Tap "Play Again" — confirm navigation returns to the Double Chase settings screen.
5. Start again, use 3 players, give each exactly 7 points (tap in a 3-way rotation for all 21).
6. After the 21st tap, confirm "It's a Tie!" dialog appears listing all three names.
7. Tap "Back to Menu" — confirm navigation returns to the game mode screen.

- [ ] **Step 4: Commit**

```bash
git add lib/modules/double_chase/game/double_chase_game_screen.dart
git commit -m "feat: show match result dialog at end of Double Chase game"
```
