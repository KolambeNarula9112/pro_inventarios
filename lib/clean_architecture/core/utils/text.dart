import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_translate/extensions/string_extension.dart';

extension Truncate on String {
  String truncate({required int max, String suffix = ''}) {
    return length < max
        ? this
        : '${substring(0, substring(0, max - suffix.length).lastIndexOf(" "))}$suffix';
  }

  String truncateE({required int max, String suffix = ''}) {
    return length < max ? this : '${substring(0, max - suffix.length)}$suffix';
  }
}

FutureBuilder<String> futureText(String sourceText,
    {TextStyle? style, TextAlign? textAlign}) {
  return FutureBuilder(
      future: Get.locale == null
          ? sourceText.translate()
          : sourceText.translate(
              sourceLanguage: 'en',
              targetLanguage: Get.locale!.languageCode.substring(0, 2)),
      builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
        return Text(snapshot.data ?? '', style: style, textAlign: textAlign);
      });
}
