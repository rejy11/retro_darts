# Double Chase Restart — Design Spec

**Date:** 2026-04-29  
**Status:** Approved

## Summary

Add restart functionality to the Double Chase game screen, matching the existing X01 restart pattern. The AppBar refresh button resets the current game in-place with the same players, without navigating to settings.

## Changes

### `DoubleChaseGameBloc` — add `restart()`

```dart
void restart() {
  service.startNewGame(service.match.players);
  emit(_stateFromService());
}
```

`startNewGame` already exists on the service and resets `points`, `currentDouble`, and everything else. No service changes needed.

### `DoubleChaseGameScreen` — fill in `_showRestartDialog` stub

Replace the empty stub with a confirm dialog using `createAlertDialog` (same helper used by X01):

- **CANCEL** — dismisses the dialog, no state change
- **YES** — calls `bloc.restart()`, then dismisses the dialog

If a result dialog is open when the user taps the AppBar refresh icon, the confirm dialog stacks on top. On confirm, the game resets to `InProgress`; the result dialog's `listenWhen` will not re-fire since it only triggers on transition away from `InProgress`.

## Files Changed

| File | Change |
|------|--------|
| `lib/modules/double_chase/game/double_chase_game_bloc.dart` | Add `restart()` method |
| `lib/modules/double_chase/game/double_chase_game_screen.dart` | Implement `_showRestartDialog` |

## Out of Scope

- No changes to `DoubleChaseGameService` — `startNewGame` already handles the reset
- No changes to the result dialog ("Play Again" continues to navigate to settings)
- No changes to X01
