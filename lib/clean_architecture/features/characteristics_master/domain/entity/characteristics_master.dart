import 'package:equatable/equatable.dart';

class CharacteristicsMaster extends Equatable {
  final String id;
  final String name;
  final List<String> values;

  const CharacteristicsMaster(
      {required this.id, required this.name, required this.values});

  @override
  List<Object?> get props => [id];
}
