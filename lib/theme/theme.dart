import 'package:flutter/material.dart';

class TextConstants {
  static const String fontFamilyOpenSans = 'OpenSans';

  // Text styles
  static const TextStyle bodyTextStyle = TextStyle(
    fontFamily: fontFamilyOpenSans,
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: Color(0xff232323),
  );

  static const TextStyle headingTextStyle = TextStyle(
    fontFamily: fontFamilyOpenSans,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Color(0xff232323),
  );

  static const TextStyle subheadingTextStyle1 = TextStyle(
    fontFamily: fontFamilyOpenSans,
    fontSize: 10,
    fontWeight: FontWeight.w400,
  );
}
