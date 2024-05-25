import 'dart:io';

import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class Sync {
  List<Map<String, String>> pathDataKeys = [];
  List<Map<String, String>> urlDataKeys = [];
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
        // if (key == "dependencyphotos" && indent == 4 ||
        //     key == "dependencyphotos" && indent == 0) {
        //   //Debug("dep_dep_dep", [key, indent.toString()]);

        //   jsonObj.remove('dependencyphotos');
        // }
        // Recursively traverse the value
        if (type == 'createKey' &&
            jsonObj[key] is String &&
            jsonObj[key].toString().contains('/data/user/')) {
          final uid = 'media-id-${const Uuid().v1()}';
          pathDataKeys.add({uid: value});
          jsonObj[key] = uid;
          Debug("media_file_obj", jsonObj[key]);
        }
        // if (value is String && value.contains('cache'))
        //   Debug("cache_cache", value);

        // if (type == 'replaceUrl' &&
        //     value is String &&
        //     value.contains('media-id-') &&
        //     datakeys
        //         .where((element) => element.toString().contains(value))
        //         .isNotEmpty) {
        //   jsonObj[key] = datakeys[jsonObj[key]];
        // }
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
        recursiveTraverse(value,
            indent: indent + 2,
            keyId: newKeyId,
            type: type == "createKey" ? "createKey" : "replaceUrl");
      });
    }
    // Check if the current object is a List
    else if (jsonObj is List) {
      // List<int> emptyElementList = [];
      for (var i = 0; i < jsonObj.length; i++) {
        // if (jsonObj[i].length == 0) {
        //   emptyElementList.add(i);
        //   Debug('test_test', jsonObj[i]);
        // }
        //Debug("key_key_loop", key);

        // Print the index with appropriate indentation
        Debug.info('${' ' * indent}[$i]:');
        // if (jsonObj[i] is String && jsonObj[i].contains('cache'))
        //   Debug("cache_cache", jsonObj[i]);

        //Recursively traverse the item
        if (type == 'createKey' &&
            jsonObj[i] is String &&
            jsonObj[i].toString().contains('/data/user/')) {
          final uid = 'media-id-${const Uuid().v1()}';
          pathDataKeys.add({uid: jsonObj[i]});
          jsonObj[i] = uid;
          Debug("media_file_loop", jsonObj[i]);
        }
        // if (type == 'replaceUrl' &&
        //     jsonObj[i] is String &&
        //     jsonObj[i].toString().contains('media-id-') &&
        //     datakeys
        //         .where((element) =>
        //             element.toString().contains(jsonObj[i].toString()))
        //         .isNotEmpty) {
        //   jsonObj[i] = datakeys[jsonObj[i]];
        // }

        if (type == 'replaceUrl' &&
            jsonObj[i] is String &&
            jsonObj[i].toString().contains('media-id-')) {
          //jsonObj[i] = datakeys[jsonObj[i]];
          final oneDataKey =
              urlDataKeys.where((element) => jsonObj[i] == element.keys.first);

          Debug("replaceUrl", [jsonObj[i], oneDataKey.first[jsonObj[i]]]);
          jsonObj[i] = oneDataKey.first[jsonObj[i]];
        }
        recursiveTraverse(jsonObj[i],
            indent: indent + 2,
            keyId: keyId,
            type: type == "createKey" ? "createKey" : "replaceUrl");
      }
      // for (var i = 0; i < emptyElementList.length; i++) {
      //   jsonObj.removeAt(emptyElementList[i] - i);
      // }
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
        Constants.myLocalDB.delete(directoryName);
      }
      return await mediaDir.delete(recursive: true);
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
