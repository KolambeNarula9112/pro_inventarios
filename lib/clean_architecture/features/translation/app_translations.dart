import 'package:get/get_navigation/src/root/internacionalization.dart';

class AppTranslations extends Translations {
  // ignore: non_constant_identifier_names
  final Map<String, String> en_US;
  // ignore: non_constant_identifier_names
  final Map<String, String> hi_IN;
  // ignore: non_constant_identifier_names
  final Map<String, String> fr_FR;
  // ignore: non_constant_identifier_names
  final Map<String, String> pt_BR;

  // ignore: non_constant_identifier_names
  AppTranslations(
      {required this.en_US,
      required this.hi_IN,
      required this.fr_FR,
      required this.pt_BR});

  static AppTranslations fromJson(dynamic json) {
    return AppTranslations(
      en_US: Map<String, String>.from(json["en_US"]),
      hi_IN: Map<String, String>.from(json["hi_IN"]),
      fr_FR: Map<String, String>.from(json["fr_FR"]),
      pt_BR: Map<String, String>.from(json["pt_BR"]),
    );
  }

  @override
  Map<String, Map<String, String>> get keys => {
        "en_US": en_US,
        "hi_IN": hi_IN,
        "fr_FR": fr_FR,
        "pt_BR": pt_BR,
      };
}
