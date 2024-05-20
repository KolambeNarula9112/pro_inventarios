import 'package:flutter/material.dart';

class Ss {
  final BuildContext context;
  double? height;
  double? width;
  Ss(this.context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
  }
}
