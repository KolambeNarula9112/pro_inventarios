import 'dart:convert';

import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/exception.dart';
import 'package:fabioo/clean_architecture/features/translation/app_translations.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class TranslationProvider {
  Future<AppTranslations?> getTranslations() async {
    http.Client client = http.Client();
    AuthService auth = Get.find();
    const translationEndpoint =
        "${Constants.proInventariosBaseAPI}${APIPath.getTranslation}";
    try {
      final response = await client.get(
        Uri.parse(translationEndpoint),
        headers: {
          'Authorization': 'Bearer ${auth.authToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }
      final data = jsonDecode(response.body);

      Map<String, dynamic> trans = {};

      (data['translation'] as List<dynamic>).map((e) {
        switch (e['name']) {
          case 'English':
            trans['en_US'] = e['translation'];
            break;
          case 'Hindi':
            trans['hi_IN'] = e['translation'];
            break;
          case 'French':
            trans['fr_FR'] = e['translation'];
            break;
          case 'Português':
            //Debug("port_trans",e['translation']);
            // Map<String, dynamic> uniqueMap = {};
            // Set<dynamic> seenValues = {};
            // e['translation'].forEach((key, value) {
            //   if (seenValues.add(key)) {
            //     uniqueMap[key] = value;
            //   }
            // });
            trans['pt_BR'] = e['translation'];
            break;
          default:
        }
      }).toList();

      return AppTranslations.fromJson(trans);
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }
}
