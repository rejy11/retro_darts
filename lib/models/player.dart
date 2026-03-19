import 'package:equatable/equatable.dart';

class Player with EquatableMixin {
  const Player({required this.id, required this.name});

  final int id;
  final String name;

  Player copyWith({int? id, String? name}) =>
      Player(id: id ?? this.id, name: name ?? this.name);

  @override
  List<Object?> get props => [id, name];
}
