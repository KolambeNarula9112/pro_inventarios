import 'package:equatable/equatable.dart';
import 'package:fabioo/clean_architecture/core/utils/exception.dart';

abstract class Failure extends Equatable {
  final int statusCode;
  final String message;

  const Failure({required this.message, required this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

class ApiFailure extends Failure {
  const ApiFailure({required super.message, required super.statusCode});
  ApiFailure.fromException(ApiException exception)
      : this(message: exception.message, statusCode: exception.statusCode);
}
