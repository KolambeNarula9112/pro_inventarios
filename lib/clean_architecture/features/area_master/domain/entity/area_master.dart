import 'package:equatable/equatable.dart';

class AreaMaster extends Equatable {
  final String id;
  final String name;

  const AreaMaster({required this.id, required this.name});

  @override
  // TODO: implement props
  List<Object?> get props => [id];
}
