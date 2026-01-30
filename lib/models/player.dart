import 'package:freezed_annotation/freezed_annotation.dart';

part 'player.freezed.dart';

@freezed
class Player with _$Player {
  const Player({
    required this.id,
    required this.name,
    required this.remainingScore,
    this.checkoutRoute,
    this.previousScores = const [],
  });

  @override
  final int id;
  @override
  final String name;
  @override
  final int remainingScore;
  @override
  final String? checkoutRoute;
  @override
  final List<int> previousScores;

}
