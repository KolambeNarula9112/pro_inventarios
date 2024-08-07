import 'package:dartz/dartz.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/failure.dart';
import 'package:get/get.dart';

typedef DataMap = Map<String, dynamic>;

typedef DaynamicMap = Map<dynamic, dynamic>;

typedef DataMapString = Map<String, String>;

typedef ResultFuture<T> = Future<Either<Failure, T>>;

typedef ResultVoid = ResultFuture<void>;

bool isDouble(String num) {
  List<String> numArr = num.split(".");
  return numArr.length == 2 &&
          int.tryParse(numArr[0]) != null &&
          int.tryParse(numArr[1]) != null &&
          int.parse(numArr[0]) % 1 == 0 &&
          int.parse(numArr[1]) % 1 == 0
      ? true
      : false;
}

bool isInt(String num) {
  return int.tryParse(num) != null && int.parse(num) % 1 == 0 ? true : false;
}

double truncateDouble(double val, {int decimals = 2}) {
  String valString = val.toString();
  int dotIndex = valString.indexOf('.');

  // not enough decimals
  int totalDecimals = valString.length - dotIndex - 1;
  if (totalDecimals < decimals) {
    decimals = totalDecimals;
  }

  valString = valString.substring(0, dotIndex + decimals + 1);

  return double.parse(valString);
}

double strToDouble(String validIntOrDouble) {
  try {
    return validIntOrDouble.contains(".")
        ? truncateDouble(double.parse(validIntOrDouble))
        : int.parse(validIntOrDouble) * 1.00;
  } catch (error, stack) {
    Debug("strToDoubleException", [stack, validIntOrDouble]);
    throw Exception(error);
  }
}

extension Translation on String {
  String get trr => replaceAll(' ', '_').tr;
}
