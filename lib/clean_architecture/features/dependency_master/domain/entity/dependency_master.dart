import 'package:equatable/equatable.dart';

class DependencyMaster extends Equatable {
  final String id;
  final String name;

  const DependencyMaster({required this.id, required this.name});

  @override
  List<Object?> get props => [id];
}
