import 'package:fabioo/model/user.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../api_path.dart';
import '../../clean_architecture/core/utils/debugger.dart';
import '../../clean_architecture/core/utils/generic_remote_datasource.dart';
import '../../save_data.dart';
import '../../services/auth_service.dart';
import '../../utility/constants.dart';
import 'package:http/http.dart' as http;

class SettingsController extends GetxController {
  bool isLoading = false;
  User? userProfile;
  @override
  void onInit() {
    Debug.info("settings_controller_init");
    isLoading = true;
    getUserProfile().then((val) {
      Debug("get_user_profile_1", val);
      //Fluttertoast.showToast(msg: "Get User Profile ${val.toString()}");
      userProfile = val;
      isLoading = false;
    }).onError((error, stacktrace) {
      UserRepository.singOut();
    });
    super.onInit();
  }

  Future<User> getUserProfile() async {
    final authService = Get.find<AuthService>();
    final String endpoint =
        '${Constants.proInventariosBaseAPI}${APIPath.getUserProfile}?user=${authService.authUserId}';
    http.Client client = http.Client();
    final dto = GenericRemoteDatasourceImplementation(client: client);
    final user = await dto.getRequestObj<User>(endpoint, '',
        authToken: authService.authToken.value, responseDataKey: 'user');
    return user;
  }

  Future<User> updateUserProfile(Map<String, String> data) async {
    final authService = Get.find<AuthService>();
    final String endpoint =
        '${Constants.proInventariosBaseAPI}${APIPath.updateUserProfile}/${authService.authUserId}';
    http.Client client = http.Client();
    final dto = GenericRemoteDatasourceImplementation(client: client);
    final response = await dto.createRequestMultipart<User>(data, endpoint,
        type: "PUT",
        authToken: authService.authToken.value,
        responseDataKey: 'user',
        fileDataFieldName: 'profilepic',
        fileFieldName: 'profilepic');
    return response;
  }
}
