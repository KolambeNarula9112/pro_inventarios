import 'package:flutter/material.dart';

TextStyle setTextStyle(fontSize, fontWeight, [fontColor = Colors.black]) {
  return TextStyle(
      fontSize: fontSize.toDouble(),
      fontWeight: fontWeight,
      color: fontColor,
      fontFamily: 'OpenSans'
  );
}