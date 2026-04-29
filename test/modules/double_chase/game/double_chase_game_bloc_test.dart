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
