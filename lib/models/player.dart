import 'package:equatable/equatable.dart';

class Player with EquatableMixin {
  const Player({
    required this.id,
    required this.name,
    required this.remainingScore,
    this.checkoutRoute,
    this.previousScores = const [],
  });

  final int id;
  final String name;
  final int remainingScore;
  final String? checkoutRoute;
  final List<int> previousScores;

  Player copyWith({
    int? id,
    String? name,
    int? remainingScore,
    String? checkoutRoute,
    List<int>? previousScores,
  }) => Player(
    id: id ?? this.id,
    name: name ?? this.name,
    remainingScore: remainingScore ?? this.remainingScore,
    checkoutRoute: checkoutRoute ?? this.checkoutRoute,
    previousScores: previousScores ?? this.previousScores,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    remainingScore,
    checkoutRoute,
    previousScores,
  ];
}
