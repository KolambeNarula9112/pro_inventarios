import 'package:get/get_navigation/src/root/internacionalization.dart';

class AppTranslations extends Translations {
  // ignore: non_constant_identifier_names
  final Map<String, String> en_US;
  // ignore: non_constant_identifier_names
  final Map<String, String> hi_IN;

  // ignore: non_constant_identifier_names
  AppTranslations({required this.en_US, required this.hi_IN});

  static AppTranslations fromJson(dynamic json) {
    return AppTranslations(
      en_US: Map<String, String>.from(json["en_US"]),
      hi_IN: Map<String, String>.from(json["hi_IN"]),
    );
  }

  @override
  Map<String, Map<String, String>> get keys => {
        "en_US": en_US,
        "hi_IN": hi_IN,
      };
}
