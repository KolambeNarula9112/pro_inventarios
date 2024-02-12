import 'dart:convert';
import 'package:fabioo/model/user.dart';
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
    final User user = User.fromJson( jsonDecode(response.body)["user"] );
    return user;
  }
}
