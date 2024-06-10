import 'package:flutter/material.dart';

import 'colors.dart';

TextStyle setTextStyle(fontSize, fontWeight, [fontColor = Colors.black]) {
  return TextStyle(
      fontSize: fontSize.toDouble(),
      fontWeight: fontWeight,
      color: fontColor,
      fontFamily: 'OpenSans');
}

withoutIconInputDecoration({hintText}) {
  return InputDecoration(
    fillColor: appColorGrey,
    contentPadding: const EdgeInsets.all(12),
    isDense: true,
    hintText: hintText,
    enabledBorder:
        OutlineInputBorder(borderSide: BorderSide(color: appColorGrey)),
    focusedBorder:
        OutlineInputBorder(borderSide: BorderSide(color: appColorGrey)),
    errorBorder:
        const OutlineInputBorder(borderSide: BorderSide(color: Colors.red)),
    hintStyle: setTextStyle(13, FontWeight.w400, appColorGrey),
  );
}

// light red
const TextStyle orange10w600 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 10);
const TextStyle orange12w600 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 12);
const TextStyle orange12w700 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 12);
const TextStyle orange14w500 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 14);
const TextStyle orange14w600 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 14);
const TextStyle orange14w700 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 14);
const TextStyle orange14w800 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w800,
    fontSize: 14);
const TextStyle orange16w400 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 16);
const TextStyle orange16w700 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 16);
const TextStyle orange20w700 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 20);
const TextStyle orange45w700 = TextStyle(
    color: AppColors.orange,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 45);

//dark red
const TextStyle darkRed12w500 = TextStyle(
    color: AppColors.darkRed,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 12);
const TextStyle darkRed14w400 = TextStyle(
    color: AppColors.darkRed,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 14);
const TextStyle darkRed14w500 = TextStyle(
    color: AppColors.darkRed,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 14);
const TextStyle darkRed16w500 = TextStyle(
    color: AppColors.darkRed,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 16);
const TextStyle darkRed16w700 = TextStyle(
    color: AppColors.darkRed,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 16);

const TextStyle lightRed2_13w700 = TextStyle(
    color: AppColors.lightRed2,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 13);

// white
const TextStyle white8w400 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 8);
const TextStyle white10w600 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 10);
const TextStyle white10w600Strike = TextStyle(
    decoration: TextDecoration.lineThrough,
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 10);
const TextStyle white12w400 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 12);
const TextStyle white12w500 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 12);
const TextStyle white12w600 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 12);
const TextStyle white12w700 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 12);
const TextStyle white11w400 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 11);
const TextStyle white14w400 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 14);
const TextStyle white14w500 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 14);
const TextStyle white16w600 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 16);
const TextStyle white14w600 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 14);
const TextStyle white13w600 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 13);
const TextStyle white14w700 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 14);
const TextStyle white14w800 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w800,
    fontSize: 14);
const TextStyle white12w800Strike = TextStyle(
    decoration: TextDecoration.lineThrough,
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w800,
    fontSize: 12);
const TextStyle white15w700 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 15);
const TextStyle white16w700 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 16);
const TextStyle white20w500 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 20);
const TextStyle white20w700 = TextStyle(
    color: AppColors.white,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 20);

// grey
const TextStyle grey14w400 = TextStyle(
    color: Colors.grey,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 14);
const TextStyle grey14w600 = TextStyle(
    color: Colors.grey,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 14);

const TextStyle grey15w400 = TextStyle(
    color: Colors.grey,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 15);
const TextStyle grey16w600 = TextStyle(
    color: Colors.grey,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 16);

const TextStyle grey16w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 16);

const TextStyle grey14w500 = TextStyle(
    color: Colors.grey,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 14);

//
const TextStyle green14w400 = TextStyle(
    color: AppColors.green,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 14);

// navy light blue
const TextStyle navyLightBlue14w400 = TextStyle(
    color: AppColors.navyBlueLight,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 14);

const TextStyle navyBlue10w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 10);
const TextStyle navyBlue12w400 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 12);
const TextStyle navyBlue12w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 12);
const TextStyle navyBlue12w600 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 12);
const TextStyle navyBlue13w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 13);
const TextStyle navyBlue15w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 13);
const TextStyle navyBlue13w600 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 13);
const TextStyle navyBlue14w400 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 14);
const TextStyle navyBlue14w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 14);
const TextStyle navyBlue14w600 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 14);
const TextStyle navyBlue14w700 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 14);
const TextStyle navyBlue15w400 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 15);
const TextStyle navyBlue15w600 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 15);
const TextStyle navyBlue16w400 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w400,
    fontSize: 16);
const TextStyle navyBlue16w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 16);
const TextStyle navyBlue16w600 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 16);
const TextStyle navyBlue16w700 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 16);
const TextStyle navyBlue18w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 18);
const TextStyle navyBlue20w500 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 20);
const TextStyle navyBlue20w600 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 20);
const TextStyle navyBlue20w700 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 20);
const TextStyle navyBlue24w600 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 24);
const TextStyle navyBlue30w700 = TextStyle(
    color: AppColors.navyBlue,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 30);

//black
const TextStyle black10w500 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 10);
const TextStyle black14w500 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 14);
const TextStyle black14w200 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w200,
    fontSize: 14);
TextStyle purple14w500 = TextStyle(
    color: appColorPurple,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 14);
const TextStyle black17w600 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 17);
const TextStyle black18w700 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 18);
const TextStyle black16w700 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w700,
    fontSize: 16);
const TextStyle black16w600 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 16);
const TextStyle black20w600 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w600,
    fontSize: 20);
const TextStyle black12w500 = TextStyle(
    color: Colors.black,
    fontFamily: 'OpenSans',
    fontWeight: FontWeight.w500,
    fontSize: 12);
//OpenSans black
const TextStyle OpenSansBlack20w600 = TextStyle(
    fontFamily: 'OpenSans',
    color: Color(0xff1A1C1F),
    fontWeight: FontWeight.w600,
    fontSize: 20);

const TextStyle OpenSansBlack16w700 = TextStyle(
    fontFamily: 'OpenSans',
    color: Color(0xff1A1C1F),
    fontWeight: FontWeight.w700,
    fontSize: 16);

const TextStyle OpenSansBlack10w400 = TextStyle(
    fontFamily: 'OpenSans',
    color: Color(0xff1A1C1F),
    fontWeight: FontWeight.w400,
    fontSize: 10);

const TextStyle OpenSansOrange14w700 = TextStyle(
    color: Color(0xffFF6666),
    fontWeight: FontWeight.w700,
    fontSize: 14,
    fontFamily: "OpenSans");

const TextStyle OpenSansBlack14w700 = TextStyle(
    fontFamily: "OpenSans",
    fontSize: 16,
    color: Color(0xff1A1C1F),
    fontWeight: FontWeight.w700);

// blue

const TextStyle OpenSansBlue14w600 = TextStyle(
    fontFamily: "OpenSans",
    fontSize: 14,
    color: Color(0xff0A3055),
    fontWeight: FontWeight.w600);

const TextStyle OpenSansBlue16w600 = TextStyle(
    fontFamily: "OpenSans",
    fontSize: 16,
    color: Color(0xff0A3055),
    fontWeight: FontWeight.w600);

const TextStyle OpenSansBlue16w400 = TextStyle(
    fontFamily: "OpenSans",
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Color(0xff0A3055));

//white
const TextStyle OpenSansWhite10w600 = TextStyle(
    fontFamily: "OpenSans",
    fontSize: 10,
    color: Colors.white,
    fontWeight: FontWeight.w600);

const TextStyle OpenSansWhite12w700 = TextStyle(
    fontFamily: "OpenSans",
    fontSize: 12,
    color: Colors.white,
    fontWeight: FontWeight.w700);
