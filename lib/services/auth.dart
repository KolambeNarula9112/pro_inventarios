import 'dart:convert';
import 'package:fabioo/model/user.dart';
import 'package:fabioo/pages/support/contacts.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Auth {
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

  Future<User> login(Map<String, dynamic> data) async {
    const endpoint = "http://192.168.29.87:8180/api/auth/login";
    final uri = Uri.parse(endpoint);
    final response = await http.post(uri,
        headers: <String, String>{"Content-Type": "application/json"},
        body: jsonEncode(data));
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Server error");
    }
    final User user = User.fromJson(jsonDecode(response.body)["user"]);
    return user;
  }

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

//  Future<User> changepassword(Map<String, dynamic> data) async {
//     const endpoint = "http://192.168.29.87:8180/api/auth/reset-password";
//     final uri = Uri.parse(endpoint);
  // final response = await http.put(
  //   uri,
  //   headers: <String, String>{"Content-Type": "application/json"},
  //   body: jsonEncode(data),
  // );
//     print(response.body);
//     if (response.statusCode != 200 && response.statusCode != 201) {
//       throw Exception("Server error");
//     }
//     final User user = User.fromJson(jsonDecode(response.body)["user"]);
//     return user;
//   }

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
}











  // Future<User> requestresetpassword(Map<String, dynamic> data) async {
  //   const endpoint =
  //       "http://192.168.29.87:8180/api/auth/request-reset-password";
  //   final uri = Uri.parse(endpoint);
  //   final response = await http.post(uri,
  //       headers: <String, String>{"Content-Type": "application/json"},
  //       body: jsonEncode(data));
  //        print(response.body);
  //   if (response.statusCode == 200 && response.statusCode == 201) {
  //     throw Exception("Server error");
  //   }
  //   final User user = User.fromJson(jsonDecode(response.body)["user"]);
  //   return user;
  // }

