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

  group('undoPoint', () {
    test('removes the last point and decrements currentDouble', () {
      service.recordPoint(alice, DoubleType.one);
      service.recordPoint(bob, DoubleType.two);
      service.undoPoint();
      expect(service.match.points.length, 1);
      expect(service.match.currentDouble, DoubleType.two);
    });

    test('does not crash when undoing the first point (currentDouble at D1)', () {
      service.recordPoint(alice, DoubleType.one);
      expect(() => service.undoPoint(), returnsNormally);
      expect(service.match.points.isEmpty, true);
      expect(service.match.currentDouble, DoubleType.one);
    });

    test('does nothing when called on an empty game', () {
      expect(() => service.undoPoint(), returnsNormally);
      expect(service.match.points.isEmpty, true);
      expect(service.match.currentDouble, DoubleType.one);
    });
  });
}
