import 'dart:io';
import 'dart:math';

import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;

class Sync {
  List<Map<String, String>> pathDataKeys = [];
  List<Map<String, String>> urlDataKeys = [];
  List<Map<String, String>> downloadPathDataKeys = [];
  List<Map<String, String>> downloadUrlDataKeys = [];
  var random = Random();

  void recursiveTraverse(dynamic jsonObj,
      {int indent = 0, String keyId = '', String type = "createKey"}) {
    // Check if the current object is a Map
    if (jsonObj is Map) {
      final jsonObjCopy = Map<String, dynamic>.from(jsonObj);
      jsonObjCopy.forEach((key, value) {
        // Print the key with appropriate indentation
        Debug.info('${' ' * indent}$key:');

        String newKeyId = '';
        if (keyId.isNotEmpty) {
          newKeyId = '$key.$keyId';
        } else {
          newKeyId = key;
        }
        Debug("key_key_obj", newKeyId);

        if (type == 'downloadCreateKey' &&
            jsonObj[key] is String &&
            jsonObj[key].toString().contains('https://')) {
          final uid = 'media-id-${const Uuid().v1()}';
          downloadUrlDataKeys.add({uid: value});
          jsonObj[key] = uid;
          Debug("media_file_obj", jsonObj[key]);
        }

        // Recursively traverse the value
        if (type == 'createKey' &&
            jsonObj[key] is String &&
            jsonObj[key].toString().contains('/data/user/')) {
          final uid = 'media-id-${const Uuid().v1()}';
          pathDataKeys.add({uid: value});
          jsonObj[key] = uid;
          Debug("media_file_obj", jsonObj[key]);
        }

        if (type == 'replaceUrl' &&
            jsonObj[key] is String &&
            jsonObj[key].toString().contains('media-id-')) {
          //jsonObj[key] = datakeys[jsonObj[key]];
          final oneDataKey = urlDataKeys
              .where((element) => jsonObj[key] == element.keys.first);
          //jsonObj["dependencyphotos"] = "one";
          Debug(
              "replaceUrl_obj", [jsonObj[key], oneDataKey.first[jsonObj[key]]]);
          jsonObj[key] = oneDataKey.first[jsonObj[key]];
          //Debug('replaceUrl', jsonObj[key]);
        }
        if (jsonObj[key].runtimeType != bool &&
            jsonObj[key].runtimeType != int) {
          if (jsonObj[key] == null ||
              jsonObj[key] == "null" ||
              jsonObj[key].isEmpty) {
            jsonObj.remove(key);
          } else {
            recursiveTraverse(value,
                indent: indent + 2,
                keyId: newKeyId,
                type: type == "createKey"
                    ? "createKey"
                    : type == "replaceUrl"
                        ? "replaceUrl"
                        : "downloadCreateKey");
          }
        }
      });
    }
    // Check if the current object is a List
    else if (jsonObj is List) {
      // List<int> emptyElementList = [];
      for (var i = 0; i < jsonObj.length; i++) {
        // Print the index with appropriate indentation
        Debug.info('${' ' * indent}[$i]:');

        if (type == 'downloadCreateKey' &&
            jsonObj[i] is String &&
            jsonObj[i].toString().contains('https://')) {
          final uid = 'media-id-${const Uuid().v1()}';
          downloadUrlDataKeys.add({uid: jsonObj[i]});
          jsonObj[i] = uid;
          Debug("media_file_loop", jsonObj[i]);
        }

        //Recursively traverse the item
        if (type == 'createKey' &&
            jsonObj[i] is String &&
            jsonObj[i].toString().contains('/data/user/')) {
          final uid = 'media-id-${const Uuid().v1()}';
          pathDataKeys.add({uid: jsonObj[i]});
          jsonObj[i] = uid;
          Debug("media_file_loop", jsonObj[i]);
        }

        if (type == 'replaceUrl' &&
            jsonObj[i] is String &&
            jsonObj[i].toString().contains('media-id-')) {
          final oneDataKey =
              urlDataKeys.where((element) => jsonObj[i] == element.keys.first);

          Debug("replaceUrl", [jsonObj[i], oneDataKey.first[jsonObj[i]]]);
          jsonObj[i] = oneDataKey.first[jsonObj[i]];
        }
        if (jsonObj[i].runtimeType != bool && jsonObj[i].runtimeType != int) {
          if (jsonObj[i] == null ||
              jsonObj[i] == "null" ||
              jsonObj[i].isEmpty) {
            jsonObj.remove(i);
          } else {
            recursiveTraverse(jsonObj[i],
                indent: indent + 2,
                keyId: keyId,
                type: type == "createKey"
                    ? "createKey"
                    : type == "replaceUrl"
                        ? "replaceUrl"
                        : "downloadCreateKey");
          }
        }
      }
    } else {
      // Print the value with appropriate indentation
      Debug.info('${' ' * indent}$jsonObj');
    }
  }

  static Future<String> createFolderInAppDocDir(String folderName) async {
    //Get this App Document Directory
    final Directory _appDocDir = await getApplicationDocumentsDirectory();
    //App Document Directory + folder name
    final Directory _appDocDirFolder =
        Directory('${_appDocDir.path}/$folderName/');

    if (await _appDocDirFolder.exists()) {
      //if folder already exists return path
      return _appDocDirFolder.path;
    } else {
      //if folder not exists create folder and then return its path
      final Directory _appDocDirNewFolder =
          await _appDocDirFolder.create(recursive: true);
      return _appDocDirNewFolder.path;
    }
  }

  static Future<FileSystemEntity> clearInspection(String directoryName,
      {bool data = false}) async {
    try {
      final Directory appDir = await getApplicationDocumentsDirectory();
      final Directory mediaDir = Directory('${appDir.path}/$directoryName');
      if (data) {
        await Constants.myLocalDB.delete(directoryName);
      }
      return await mediaDir.delete(recursive: true);
    } catch (error) {
      throw Exception(error);
    }
  }

  Future<String> downloadAndSaveFileToUploadDirectory(
      String url, String destinationDirName) async {
    try {
      // Download image
      final http.Response response = await http.get(Uri.parse(url));

      String destinationFileName = url.split('/').last;

      // Get temporary directory
      Directory uploadDir = await getApplicationDocumentsDirectory();
      final dir = await getTemporaryDirectory();

      // Create an image name
      //var filename = '${dir.path}/SaveImage${random.nextInt(100)}.jpg';
      // Create file paths for the source and destination files
      String destinationPath =
          '${uploadDir.path}/$destinationDirName/$destinationFileName';

      // Save to filesystem
      final file = File(destinationPath);
      await file.writeAsBytes(response.bodyBytes);
      return file.path;
    } catch (error) {
      throw Exception(error);
    }
  }

  static Future<XFile?> moveFileToUploadDirectory(
      String sourcePath, String destinationDirName) async {
    try {
      String destinationFileName = sourcePath.split('/').last;

      Directory uploadDir = await getApplicationDocumentsDirectory();

      // Create file paths for the source and destination files
      String destinationPath =
          '${uploadDir.path}/$destinationDirName/$destinationFileName';

      // Create a File objects for the source and destination files
      File sourceFile = File(sourcePath);
      File destinationFile = File(destinationPath);

      // Move the file from the cache directory to the upload directory
      File? newFile = await sourceFile.rename(destinationFile.path);

      return XFile(newFile.path);
    } catch (error) {
      throw Exception(error);
    }
  }
}
