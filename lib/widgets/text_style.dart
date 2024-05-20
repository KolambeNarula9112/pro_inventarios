import 'package:flutter/material.dart';

import 'colors.dart';

TextStyle setTextStyle(fontSize, fontWeight, [fontColor = Colors.black]) {
  return TextStyle(
      fontSize: fontSize.toDouble(),
      fontWeight: fontWeight,
      color: fontColor,
      fontFamily: 'OpenSans'
  );
}


withoutIconInputDecoration({hintText}){
  return InputDecoration(
    fillColor: appColorGrey,
    contentPadding: const EdgeInsets.all(12),
    isDense: true,
    hintText: hintText,
    enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: appColorGrey)),
    focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: appColorGrey)),
    errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.red)),
    hintStyle: setTextStyle(13, FontWeight.w400,appColorGrey),
  );
}