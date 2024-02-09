import 'package:fabioo/theme/color.dart';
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

  static TextStyle headingTextStyle1 =const  TextStyle(
    fontFamily: fontFamilyOpenSans,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  static  TextStyle headingTextStyle2 = TextStyle(
    fontFamily: fontFamilyOpenSans,
    fontWeight: FontWeight.w400,
    color: AppColors.text.withOpacity(0.5),
  );
  static TextStyle headingTextStyle3 =const  TextStyle(
    fontFamily: fontFamilyOpenSans,
    fontWeight: FontWeight.w800,
    color: AppColors.text,
  );

  static const TextStyle subheadingTextStyle1 = TextStyle(
    fontFamily: fontFamilyOpenSans,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: AppColors.text,
  );
  static const TextStyle subheadingTextStyle2 = TextStyle(
    fontFamily: fontFamilyOpenSans,
    //fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.text,
  );
}
