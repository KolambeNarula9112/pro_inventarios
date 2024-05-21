import 'dart:convert' as convert;
import 'dart:io';
import 'package:fabioo/services/auth.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class APICalls {
  final String path;
  final Map<String, dynamic>? body;
  List? listFile;
  File? file;
  AuthService auth = Get.find();
  late final http.Response? response;
  late final http.StreamedResponse? streamedResponse;

  APICalls({required this.path, this.body, this.file, this.listFile});

  Future<dynamic> getData({bool withHeader = false}) async {
    print(
        "test_get ${Constants.proInventariosBaseAPI + path} ${auth.authToken}");
    debugPrint(Auth.authToken);
    try {
      if (withHeader) {
        response = await http.get(
          Uri.parse(Constants.proInventariosBaseAPI + path),
          headers: {
            'Authorization': 'Bearer ${auth.authToken}',
            'Content-Type': 'application/json',
          },
        );
      } else {
        response = await http.get(
            Uri.parse(Constants.proInventariosBaseAPI + path),
            headers: {'Content-Type': 'application/json'});
      }
      print("response_response ${response.toString()}");
      return convert.jsonDecode((response!.body));
    } catch (e) {
      debugPrint(
          '========\nGET REQUEST ERROR: URL: ${Constants.proInventariosBaseAPI}$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<dynamic> postData({bool withHeader = false}) async {
    // try {
    if (withHeader) {
      response = await http.post(
        Uri.parse(Constants.proInventariosBaseAPI + path),
        body: convert.jsonEncode(body),
        headers: {
          'Authorization': 'Bearer ${Auth.authToken}',
          'Content-Type': 'application/json'
        },
      );
    } else {
      response = await http.post(
          Uri.parse(Constants.proInventariosBaseAPI + path),
          body: convert.jsonEncode(body),
          headers: {'Content-Type': 'application/json'});
    }
    return convert.jsonDecode((response?.body)!);
  }

  Future multipartPostData(
      {bool withHeader = false,
      required Map<String, String> multipartBody}) async {
    var request = http.MultipartRequest(
        'POST', Uri.parse(Constants.proInventariosBaseAPI + path));

    request.files.add(http.MultipartFile(
      'file',
      file!.readAsBytes().asStream(),
      file!.lengthSync(),
      filename: file!.path,
      contentType: MediaType('image', 'jpeg'),
    ));

    request.fields.addAll(multipartBody);
    if (withHeader) {
      Map<String, String> headers = {
        "Authorization": "Bearer ${Auth.authToken}",
        "Content-type": "multipart/form-data"
      };
      request.headers.addAll(headers);
    }
    streamedResponse = await request.send();
    response = await http.Response.fromStream(streamedResponse!);
    // debugPrint('### ${response!.body}');
    return convert.jsonDecode((response!.body));
  }

// <<<<<<< HEAD

  Future multipartPutListData(
      {bool withHeader = false,
      required Map<String, String> multipartBody}) async {
    var request = http.MultipartRequest(
        'PUT', Uri.parse(Constants.proInventariosBaseAPI + path));

    // listFile?.map((e) => request.files.add(http.MultipartFile(
    //     'file',
    //     e!.readAsBytes().asStream(),
    //     e!.lengthSync(),
    //     filename: e!.path,
    //     contentType: MediaType('image', 'jpeg'),
    //   )));

    for (int i = 0; i < listFile!.length; i++) {
      request.files.add(http.MultipartFile(
        'file',
        listFile?[i].readAsBytes().asStream(),
        listFile?[i].lengthSync(),
        filename: listFile?[i].path,
        contentType: MediaType('image', 'jpeg'),
      ));
    }

    request.fields.addAll(multipartBody);
    if (withHeader) {
      Map<String, String> headers = {
        "Authorization": "Bearer ${Auth.authToken}",
        "Content-type": "multipart/form-data"
      };
      request.headers.addAll(headers);
    }
    streamedResponse = await request.send();
    response = await http.Response.fromStream(streamedResponse!);
    // debugPrint('### ${response!.body}');
    return convert.jsonDecode((response!.body));
  }

  Future multipartPutData(
      {bool withHeader = false,
      fileImage = 'file',
      required Map<String, String> multipartBody}) async {
    var request = http.MultipartRequest(
        'PUT', Uri.parse(Constants.proInventariosBaseAPI + path));

    // listFile?.map((e) => request.files.add(http.MultipartFile(
    //     'file',
    //     e!.readAsBytes().asStream(),
    //     e!.lengthSync(),
    //     filename: e!.path,
    //     contentType: MediaType('image', 'jpeg'),
    //   )));

    request.files.add(http.MultipartFile(
      //'file',
      fileImage,
      // 'profilePic',
      file!.readAsBytes().asStream(),
      file!.lengthSync(),
      filename: file!.path,
      contentType: MediaType('image', 'jpeg'),
    ));

    request.fields.addAll(multipartBody);
    if (withHeader) {
      Map<String, String> headers = {
        "Authorization": "Bearer ${Auth.authToken}",
        "Content-type": "multipart/form-data"
      };
      request.headers.addAll(headers);
    }
    streamedResponse = await request.send();
    response = await http.Response.fromStream(streamedResponse!);
    // debugPrint('### ${response!.body}');
    return convert.jsonDecode((response!.body));
  }

// =======
  Future multipartPatchData(
      {bool withHeader = false,
      required Map<String, String> multipartBody}) async {
    var request = http.MultipartRequest(
        'PATCH', Uri.parse(Constants.proInventariosBaseAPI + path));
    request.fields.addAll(multipartBody);
    if (file != null) {
      request.files.add(http.MultipartFile(
        'file',
        file!.readAsBytes().asStream(),
        file!.lengthSync(),
        filename: file!.path,
        contentType: MediaType('image', 'jpeg'),
      ));
    }
    if (withHeader) {
      Map<String, String> headers = {
        "Authorization": "Bearer ${Auth.authToken}",
        "Content-type": "multipart/form-data"
      };
      request.headers.addAll(headers);
    }
    streamedResponse = await request.send();
    response = await http.Response.fromStream(streamedResponse!);
    // debugPrint('### ${response!.body}');
    return convert.jsonDecode((response!.body));
  }

  Future<Map<String, dynamic>?> deleteData({bool withHeader = true}) async {
    try {
      response = await http.delete(
          Uri.parse(Constants.proInventariosBaseAPI + path),
          body: convert.jsonEncode(body),
          headers: withHeader
              ? {
                  'Authorization': 'Bearer ${Auth.authToken}',
                  'Content-Type': 'application/json'
                }
              : {'Content-Type': 'application/json'});

      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      // debugPrint(e);
      // debugPrint('========\nDELETE REQUEST ERROR: URL: ${Constants.capricsBaseAPI}$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String, dynamic>?>? putData({bool withHeader = true}) async {
    try {
      if (withHeader) {
        debugPrint(
            'before request ${Auth.authToken} ${convert.jsonEncode(body)}');
        response = await http.put(
          Uri.parse(Constants.proInventariosBaseAPI + path),
          headers: {
            'Authorization': 'Bearer ${auth.authToken}',
            'Content-Type': 'application/json'
          },
          body: convert.jsonEncode(body),
        );
        // debugPrint('after request');
      } else {
        response = await http.put(
            Uri.parse(Constants.proInventariosBaseAPI + path),
            body: convert.jsonEncode(body),
            headers: {'Content-Type': 'application/json'});
      }

      debugPrint('response status: ${response!.statusCode} ${response!.body}');
      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      debugPrint(
          '========\nPUT REQUEST ERROR: URL: ${Constants.proInventariosBaseAPI}$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String, dynamic>?>? patchData({bool withHeader = true}) async {
    try {
      if (withHeader) {
        debugPrint(
            'before request ${Auth.authToken} ${convert.jsonEncode(body)}');
        response = await http.patch(
          Uri.parse(Constants.proInventariosBaseAPI + path),
          headers: {
            'Authorization': 'Bearer ${Auth.authToken}',
            'Content-Type': 'application/json'
          },
          body: convert.jsonEncode(body),
        );
        debugPrint('after request');
      } else {
        response = await http.patch(
            Uri.parse(Constants.proInventariosBaseAPI + path),
            body: convert.jsonEncode(body),
            headers: {'Content-Type': 'application/json'});
      }

      debugPrint('response status: ${response!.statusCode} ${response!.body}');
      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      debugPrint(
          '========\nPUT REQUEST ERROR: URL: ${Constants.proInventariosBaseAPI}$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }
}
