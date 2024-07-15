import 'dart:convert';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/exception.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_from_map.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

abstract class GenericRemoteDatasource {
  Future<T> getRequestObj<T>(String endpoint, String userId);

  Future<List<T>> getRequest<T>(String endpoint, String userId);

  Future<T> createRequestMultipart<T>(DataMapString data, String endpoint);

  Future<T> createRequest<T>(DataMap data, String endpoint);

  Future<dynamic> putRequest<T>(DataMap data, String endpoint, String id);

  Future<dynamic> patchRequest<T>(String endpoint, String userId);

  Future<dynamic> deleteRequest<T>(String endpoint, String userId);
}

class GenericRemoteDatasourceImplementation implements GenericRemoteDatasource {
  final http.Client _client;

  GenericRemoteDatasourceImplementation({required http.Client client})
      : _client = client;

  @override
  Future<dynamic> patchRequest<T>(String endpoint, String id) async {
    try {
      final response = await http
          .patch(Uri.parse('$endpoint/$id'), headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      });

      Debug("patchResponse", [response.statusCode, response.body]);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      return response.body;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<dynamic> deleteRequest<T>(String endpoint, String id) async {
    try {
      final response = await http
          .delete(Uri.parse('$endpoint/$id'), headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      });

      Debug("deleteResponse", [response.statusCode, response.body]);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      return response.body;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  // Future<Map<String, dynamic>> putRequest(
  //     String url, Map<String, dynamic> data) async {
  //   final response = await http.put(Uri.parse(url),
  //       headers: <String, String>{
  //         'Content-Type': 'application/json; charset=UTF-8',
  //       },
  //       body: jsonEncode(data));
  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     Map<String, dynamic> body = jsonDecode(response.body);
  //     Debug("response", body);
  //     return body;
  //   } else {
  //     Debug("get_request_failed");
  //     throw Exception('Post Request failed');
  //   }
  // }

  @override
  Future<dynamic> putRequest<T>(
      Map<dynamic, dynamic> data, String endpoint, String id,
      {String? authToken}) async {
    Debug("putRequestData", data);
    String token = '';
    try {
      token = authToken ?? '';
      final response = await http.put(
        Uri.parse('$endpoint/$id'),
        body: jsonEncode(data),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $token',
        },
      );

      Debug("patchResponse", [response.statusCode, response.body]);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      return response.body;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<List<T>> getRequest<T>(String endpoint, String userId,
      {String responseDataKey = 'data'}) async {
    Debug("endpoint", '$endpoint/$userId');
    Uri uri = Uri.parse(endpoint);
    if (userId.isNotEmpty) uri = Uri.parse('$endpoint/$userId');
    try {
      final response =
          await _client.get(uri, headers: {"apikey": "Config.apiKey"});
      Debug("__status", {response.statusCode, response.body});
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      DataMap responseBody = jsonDecode(response.body);
      List<dynamic> bodyData = responseBody[responseDataKey];

      final List<T> responseList = List<DataMap>.from(bodyData)
          .map((item) => Generic.fromMap<T>(item))
          .toList();

      return responseList;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<T> getRequestObj<T>(String endpoint, String userId,
      {String? authToken, String responseDataKey = 'data'}) async {
    Debug("endpoint", '$endpoint/$userId');
    String token = '';
    Uri uri = Uri.parse(endpoint);
    if (userId.isNotEmpty) uri = Uri.parse('$endpoint/$userId');
    try {
      token = authToken ?? '';
      final response = await _client.get(uri, headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
      });
      Debug("__status", {response.statusCode, response.body});
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      DataMap responseBody = jsonDecode(response.body);
      Debug("__status_data", {response.statusCode, response.body});
      dynamic bodyData = responseBody[responseDataKey];

      final T responseObj = Generic.fromMap<T>(bodyData);

      return responseObj;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<T> createRequestMultipart<T>(DataMapString data, String endpoint,
      {String? authToken,
      type = "POST",
      fileFieldName = "file",
      fileDataFieldName = "file",
      String responseDataKey = 'file'}) async {
    String token = '';
    try {
      Debug("generic_data", [data, endpoint]);
      token = authToken ?? '';
      final headers = {
        "Content-Type": "multipart/form-data",
        'Authorization': 'Bearer $token',
      };

      var request = http.MultipartRequest(type, Uri.parse(endpoint))
        ..fields.addAll(data);

      if (data[fileDataFieldName] != null &&
          data[fileDataFieldName]!.isNotEmpty) {
        if (data[fileDataFieldName]!.startsWith("http")) {
          request.fields[fileFieldName] = data[fileDataFieldName]!;
        } else {
          request.files.add(await http.MultipartFile.fromPath(
              fileFieldName, data[fileDataFieldName]!));
        }
      }

      request.headers.addAll(headers);
      final streamedResponse = await request.send();
      Debug("before_call", streamedResponse);
      final response = await http.Response.fromStream(streamedResponse);
      Debug("after_call", response);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }
      final DataMap responseBody = jsonDecode(response.body);
      final dynamic responseData = responseBody[responseDataKey];
      Debug("generic_api_response", responseData);
      Debug("classType", T);
      return Generic.fromMap<T>(responseData);
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<T> createRequest<T>(DataMap data, String endpoint,
      {String? authToken, String responseDataKey = 'data'}) async {
    String token = '';
    try {
      token = authToken ?? '';
      Debug("generic_data", data);
      final response = await _client.post(Uri.parse(endpoint),
          headers: <String, String>{
            "apikey": "Config.apiKey",
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode(data));

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      final DataMap responseBody = jsonDecode(response.body);
      final dynamic responseData = responseBody[responseDataKey];
      Debug("generic_api_response", responseData);
      Debug("classType", T);
      return Generic.fromMap<T>(responseData);
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }
}

/*import 'dart:convert';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/exception.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_from_map.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:get/get_connect/connect.dart';
import 'package:http/http.dart' as http;

abstract class GenericRemoteDatasource {
  Future<T> getRequestObj<T>(String endpoint, String userId);

  Future<List<T>> getRequest<T>(String endpoint, String userId);

  Future<T> createRequestMultipart<T>(
      DataMapString data, String endpoint, String? filePath);

  Future<T> createRequest<T>(DataMap data, String endpoint);

  Future<dynamic> putRequest<T>(DataMap data, String endpoint, String id);

  Future<dynamic> patchRequest<T>(String endpoint, String userId);

  Future<dynamic> deleteRequest<T>(String endpoint, String userId);
}

class GenericRemoteDatasourceImplementation implements GenericRemoteDatasource {
  final GetConnect _client;

  GenericRemoteDatasourceImplementation({required GetConnect client})
      : _client = client;

  @override
  Future<dynamic> patchRequest<T>(String endpoint, String id) async {
    try {
      final response = await http
          .patch(Uri.parse('$endpoint/$id'), headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      });

      Debug("patchResponse", [response.statusCode, response.body]);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      return response.body;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<dynamic> deleteRequest<T>(String endpoint, String id) async {
    try {
      final response = await http
          .delete(Uri.parse('$endpoint/$id'), headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      });

      Debug("deleteResponse", [response.statusCode, response.body]);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      return response.body;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<dynamic> putRequest<T>(
      DataMap data, String endpoint, String id) async {
    Debug("patchRequestData", data);
    try {
      final response = await http.put(
        Uri.parse('$endpoint/$id'),
        body: jsonEncode(data),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Debug("patchResponse", [response.statusCode, response.body]);

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      return response.body;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<List<T>> getRequest<T>(String endpoint, String userId) async {
    Debug("endpoint", '$endpoint/$userId');
    String uri = endpoint;
    if (userId.isNotEmpty) uri = '$endpoint/$userId';
    try {
      final response = await _client.get(uri, headers: {"apikey": ""});
      Debug("__status", {response.statusCode, response.body});
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode ?? 0, message: response.body);
      }

      DataMap responseBody = jsonDecode(response.body);
      List<dynamic> bodyData = responseBody['data'];

      final List<T> responseList = List<DataMap>.from(bodyData)
          .map((item) => Generic.fromMap<T>(item))
          .toList();

      return responseList;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<T> getRequestObj<T>(String endpoint, String userId) async {
    Debug("endpoint", '$endpoint/$userId');
    String uri = endpoint;
    if (userId.isNotEmpty) uri = '$endpoint/$userId';
    try {
      final response = await _client.get(uri);
      Debug("__status", {response.statusCode, response.body});
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode ?? 0, message: response.body);
      }

      DataMap responseBody = jsonDecode(response.body);
      Debug("__status_data", {response.statusCode, response.body});
      dynamic bodyData = responseBody['data'];

      final T responseObj = Generic.fromMap<T>(bodyData);

      return responseObj;
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<T> createRequestMultipart<T>(
      DataMapString data, String endpoint, String? filePath) async {
    try {
      Debug("generic_data", [data, filePath]);

      final headers = {
        "Content-Type": "multipart/form-data",
      };

      var request = http.MultipartRequest('POST', Uri.parse(endpoint))
        ..fields.addAll(data);

      if (data['profilePhotoPath'] != null &&
          data['profilePhotoPath']!.isNotEmpty) {
        if (data['profilePhotoPath']!.startsWith("http")) {
          request.fields['profilePhotoPath'] = data['profilePhotoPath']!;
        } else {
          request.files.add(await http.MultipartFile.fromPath(
              "profilePicture", data['profilePhotoPath']!));
        }
      }
      if (data['attachment'] != null && data['attachment']!.isNotEmpty) {
        if (data['attachment']!.startsWith("http")) {
          request.fields['attachment'] = data['attachment']!;
        } else {
          request.files.add(await http.MultipartFile.fromPath(
              "attachment", data['attachment']!));
        }
      }
      request.headers.addAll(headers);
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode, message: response.body);
      }

      final DataMap responseBody = jsonDecode(response.body);
      final dynamic responseData = responseBody['data'];
      Debug("generic_api_response", responseData);
      Debug("classType", T);
      return Generic.fromMap<T>(responseData);
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }

  @override
  Future<T> createRequest<T>(DataMap data, String endpoint) async {
    try {
      Debug("generic_data", data);
      final response = await _client.post(
        endpoint,
        jsonEncode(data),
        headers: <String, String>{
          "apikey": "",
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException(
            statusCode: response.statusCode ?? 0, message: response.body);
      }

      final DataMap responseBody = jsonDecode(response.body);
      final dynamic responseData = responseBody['data'];
      Debug("generic_api_response", responseData);
      Debug("classType", T);
      return Generic.fromMap<T>(responseData);
    } on ApiException {
      rethrow;
    } catch (exception) {
      throw ApiException(statusCode: 505, message: exception.toString());
    }
  }
}
*/
