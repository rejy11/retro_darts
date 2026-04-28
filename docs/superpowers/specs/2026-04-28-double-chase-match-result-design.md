# Double Chase Match Result Design

**Date:** 2026-04-28

## Overview

Implement match completion detection and winner determination for Double Chase mode. When all 21 doubles (D1–D20 + Bullseye) have been scored, the player with the most points wins. If multiple players are tied on points, the app surfaces the tie and instructs players to resolve it with a real-life bull-off (not tracked in-app).

Also fixes a latent crash in `recordPoint` where advancing `currentDouble` past Bullseye causes an index-out-of-bounds error.

---

## `MatchResult` sealed class

**File:** `lib/modules/double_chase/models/match_result.dart`

Three subtypes:

- `InProgress` — fewer than 21 points recorded; game still going
- `Winner(Player player)` — match complete, one player has the highest score
- `Tie(List<Player> tiedPlayers)` — match complete, two or more players share the highest score

---

## `DoubleChaseGameService` changes

**File:** `lib/modules/double_chase/services/double_chase_game_service.dart`

- Remove the `matchWinningPlayer` stub; replace with `MatchResult get matchResult`
- Match is complete when `match.points.length == DoubleType.values.length` (21)
- Winner is determined by counting each player's points and finding the max; single leader → `Winner`, multiple leaders → `Tie`
- Fix `recordPoint`: guard the `currentDouble` advance with `if (nextIndex < DoubleType.values.length)` so recording the Bullseye does not crash

---

## `DoubleChaseGameState` changes

**File:** `lib/modules/double_chase/game/double_chase_game_state.dart`

- Add `final MatchResult matchResult` field, initialised to `InProgress()` when the bloc is created

---

## `DoubleChaseGameBloc` changes

**File:** `lib/modules/double_chase/game/double_chase_game_bloc.dart`

- Include `matchResult: service.matchResult` in every emitted `DoubleChaseGameState` (after both `recordPoint` and `undoPoint`)

---

## UI changes

**File:** `lib/modules/double_chase/game/double_chase_game_screen.dart`

- `BlocConsumer` listener fires when `matchResult` transitions to `Winner` or `Tie`
- `Winner`: dialog showing the winner's name with Play Again / Back actions
- `Tie`: dialog listing the tied players with the message "These players are tied — do a bull-off to decide the winner!" and a Got It / Play Again action
- The game board remains visible underneath the dialog (no full-screen replacement)
- Undo after match completion is not blocked — dialog would re-appear if the state returns to Winner/Tie, but undoing past it returns to InProgress and closes naturally

---

## Out of scope

- In-app bull-off tracking (3-dart round mechanic)
- Persisting match results
