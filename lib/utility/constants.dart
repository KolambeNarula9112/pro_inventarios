import 'package:fabioo/clean_architecture/features/template/data/model/template_model.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:hive/hive.dart';

import '../model/inspectionModel/dependencies.dart';

class Constants {
  static const String proInventariosBaseAPI = 'https://api.prohouseinspection.com/api/';
  static const String proInventariosUploadsBaseAPI =
      'https://api.prohouseinspection.com/uploads/';
  // static const String proInventariosBaseAPI = 'http://10.0.2.2:8180/api/';
  // static const String proInventariosUploadsBaseAPI =
  //     'http://10.0.2.2:8000/uploads/';
  static String languageSelected = "selected_language_key";
  static String defaultLanguage = "en_US";
  static String fallbackLanguage = "en_US";
  static List<String> languageList = ["en_US", "hi_IN", "fr_FR", "pt_BR"];
  static String currentInspectionId = '';
  static String currentTemplateId = '';
  static Inspection inspection = Inspection();
  static String commonCharKey = 'common_characteristics';
  static String commonDepKey = 'common_dependencies';
  static String commonAreaKey = 'common_area';
  static List<Characteristics> commonChar = [];
  static List<Dependencies> commonDep = [];
  static List<Areas> commonArea = [];
  static TemplateModel template = TemplateModel();
  static var myLocalDB = Hive.box('myLocalDB');

  // static String userLoggedInKey = 'LOGGEDINKEY',
  //     accessToken = 'ACCESSTOKEN',
  //     userId = 'USERID',
  //     accessTokenValue = '';

  // static singOut(context) async {
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //   sharedPreferences.setBool(Constants.userLoggedInKey, false);
  //   sharedPreferences.setString(Constants.accessToken, '');
  //   accessTokenValue = '';
  //   nextScreenPushAndRemoveUntil(context, const LoginScreen());
  // }
}
