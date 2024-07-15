import 'dart:convert';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/exception.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/model/user.dart';
import 'package:fabioo/pages/support/contacts.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/api_path.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/services/storage_service.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Auth {
  static String authToken =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJfaWQiOiI2NWRkYjJiYWMwZWQ3Yjc2MTc5ODI3NzgiLCJ1c2VydHlwZSI6ImNsaWVudCIsImlhdCI6MTcxNDcyMTE4OSwiZXhwIjoxNzE1MzI1OTg5fQ.7ySxaJvSb54TScog9rmhDcdwJqH2WYeL4OkpjM19dsc';
  void registration(Map<String, dynamic> data) async {
    const endpoint = "http://192.168.29.87:8180/api/auth/registration";

    final uri = Uri.parse(endpoint);

    final response = await http.post(uri,
        headers: <String, String>{"Content-Type": "application/json"},
        body: jsonEncode(data));

    print(response.body);

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Server error");
    }
  }
//--------------------------------------------------------------------

  Future<User> login(Map<String, dynamic> data) async {
    try {
      const endpoint = "${Constants.proInventariosBaseAPI}auth/login";
      final uri = Uri.parse(endpoint);
      String? token = await FirebaseMessaging.instance.getToken();

      final response = await http.post(uri,
          headers: <String, String>{"Content-Type": "application/json"},
          body: jsonEncode({'token': token, ...data}));
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }
      final jsonData = jsonDecode(response.body);
      final User user = User.fromJson(jsonData["user"]);
      final authService = Get.find<AuthService>();
      authService.setAuthToken(jsonData['accessToken']);
      authService.setIsAuthenticated(true);
      authService.setAuthUserId(user.id);
      authService.setAuthUserEntityId(user.entityId);
      return user;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }
//--------------------------------------------------------------------

  Future<User> requestresetpassword(Map<String, dynamic> data) async {
    const endpoint =
        "http://192.168.29.87:8180/api/auth/request-reset-password";
    final uri = Uri.parse(endpoint);
    final response = await http.post(
      uri,
      headers: <String, String>{"Content-Type": "application/json"},
      body: jsonEncode(data),
    );

    print("Response status code: ${response.statusCode}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      final decodedBody = jsonDecode(response.body);
      // Check if decodedBody is not null and contains 'status' and 'message' keys
      if (decodedBody != null &&
          decodedBody is Map<String, dynamic> &&
          decodedBody.containsKey("status") &&
          decodedBody.containsKey("message")) {
        // Extract status and message from the response
        final String status = decodedBody["status"];
        final String message = decodedBody["message"];
        print("Status: $status");
        print("Message: $message");
        // Return a User object with the obtained status
        return User(
          id: '',
          name: '',
          email: '',
          status: status,
          password: '',
          userType: '',
          contacts: [],
          emails: [],
          entityId: "",
          createdAt: '',
          updatedAt: '',
          v: 0,
          fname: '',
          lname: '',
          profilepic: '',
        );
      } else {
        // Handle invalid response body
        throw Exception(
            "Invalid response body: missing 'status' or 'message' key");
      }
    } else {
      throw Exception("Server error");
    }
  }
//--------------------------------------------------------------------

  Future<User> changepassword(Map<String, dynamic> data) async {
    const endpoint = "http://192.168.29.87:8180/api/auth/reset-password";
    final uri = Uri.parse(endpoint);
    final response = await http.put(
      uri,
      headers: <String, String>{"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
    print(response.body);
    if (response.statusCode != 200) {
      throw Exception('Failed to update data');
    }
    final Map<String, dynamic>? responseData = jsonDecode(response.body);
    if (responseData != null && responseData["user"] != null) {
      final User user = User.fromJson(responseData["user"]);
      return user;
    } else {
      // Handle the case where the "user" field is null or missing
      throw Exception('User data is missing in the response');
    }
  }
//--------------------------------------------------------------------

  Future<User> addUser(Map<String, dynamic> userData) async {
    const endpoint = "http://localhost:8181/api/user/add";
    final uri = Uri.parse(endpoint);
    final response = await http.post(
      uri,
      headers: <String, String>{
        "Authorization": "Bearer $authToken", // Include auth token in headers
      },
      body: jsonEncode(userData),
    );
    print(response.body);
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Server error");
    }
    final Map<String, dynamic> responseData = jsonDecode(response.body);
    final User user = User.fromJson(responseData["user"]);
    return user;
  }

  //-----------------------------------------------------------

  Future<InspectionModels> getInspections() async {
    final authService = Get.find<AuthService>();
    Debug.info("get_Inspections");
    APICalls apiCalls = APICalls(
        path: "${APIPath.getInspections}/${authService.authUserId}", body: {});
    dynamic response = await apiCalls.getData(withHeader: true);
    InspectionModels inspectionModels = InspectionModels.fromJson(response);
    Debug("get_inspection", inspectionModels);
    return inspectionModels;
  }
}
