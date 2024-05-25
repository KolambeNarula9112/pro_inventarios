import 'dart:convert';
import 'package:dartz/dartz_unsafe.dart';
import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/bindings/app_binding.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
import 'package:fabioo/clean_architecture/core/utils/log.dart';
import 'package:fabioo/clean_architecture/features/media_upload/data/model/media_upload_model.dart';
import 'package:fabioo/clean_architecture/features/media_upload/utils/sync.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/services/storage_service.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:workmanager/workmanager.dart';
import 'model/login.dart';
import 'package:deepcopy/deepcopy.dart';
import 'package:http/http.dart' as http;

const testData = {
  'name': 'John',
  'dependencyphotos': [
    '/data/user/0/com.example.fabioo/cache/CAP2259082323676972051.jpg',
    '/data/user/0/com.example.fabioo/cache/CAP5809068874201212762.jpg'
  ],
  'dependency': [
    {
      'dependencyphotos':
          '/data/user/0/com.example.fabioo/cache/CAP2259082323676972053.jpg'
    },
    {
      'dependencyphotos':
          '/data/user/0/com.example.fabioo/cache/CAP5809068874201212764.jpg'
    }
  ],
  'age': 30,
  'address': {
    'street': '123 Main St',
    'city': 'Anytown',
    'country': {'name': 'USA', 'code': 'US'}
  },
  'phones': [
    {'type': 'home', 'number': '555-555-5555'},
    {'type': 'work', 'number': '555-555-5556'}
  ]
};

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    // StorageService ssInsp = StorageService();
    String id = '664ae92a4c770376074bf427';
    // final storeObj = await ssInsp.initInspection(inspectionId);
    // storeObj.reset();
    // storeObj.syncStatus = "sync_inprocess";
    // storeObj.syncCurrentStatus = "sync_inprocess";
    // storeObj.log("sync started successfully");
    // print(storeObj.syncStatus);
    // print(storeObj.syncCurrentStatus);
    // print(storeObj.getLog);
    //await Get.putAsync(() => Log().init());
    print(id);
    await Log.wl(id, "log1");
    await Log.wl(id, "log2");
    //Log.get().pl(id, "log2");
    print(await Log.rl(id));

    return Future.value(true);
  });
/*
  Workmanager().executeTask((task, inputData) async {
    // Your background task logic goes here
    Debug.info("Background task is running");

    // StorageService ssInsp = StorageService();
    // ssInsp.initInspection(inputData!['inspectionId']);
    // Debug.info(ssInsp.syncStatus ?? '');
    // Debug.info(ssInsp.syncCurrentStatus ?? '');
    // Debug.info(ssInsp.getLog ?? '');
    String inspectionId = inputData!['inspectionId'];
    StorageService ssInsp = StorageService();
    try {
      ssInsp.initInspection(inspectionId);
      ssInsp.reset();
      ssInsp.syncStatus = "sync_inprocess";
      ssInsp.syncCurrentStatus = "sync_inprocess";
      ssInsp.log("sync started successfully1");
      Debug("inspectionId", inspectionId);
      if (inputData['inspectionData'] == 'null') {
        ssInsp.syncStatus = "complete";
        ssInsp.syncCurrentStatus = "inspection_data_empty";
        ssInsp.log("no inspection data found");
        Debug.info("no inspection data found");
        return Future.value(true);
      }
      Debug("inspectionInputData", [
        jsonDecode(inputData['inspectionData']),
        inputData['inspectionData'].runtimeType
      ]);
      Map<dynamic, dynamic> inspectionData =
          jsonDecode(inputData['inspectionData']);
      Sync syncObj = Sync();
      ssInsp.syncCurrentStatus = "path_replace_started";
      ssInsp.log("path replace started successfully");
      Map<dynamic, dynamic> dataCopy = inspectionData.deepcopy();
      syncObj.recursiveTraverse(dataCopy);
      ssInsp.syncCurrentStatus = "path_replace_done";
      ssInsp.log("path replace done successfully");
      Debug("data_keys", syncObj.pathDataKeys);
      Debug("data_copy", dataCopy);
      // } catch (error) {
      //   ssInsp.syncCurrentStatus = "error";
      //   ssInsp.log(error.toString());
      //   Debug("sync_failure_error", error);
      // }

      //syncObj.recursiveTraverse(dataCopy, type: "replaceUrl");
      //Debug("data_copy_after_replace", dataCopy);

      // Debug.info("beforeRegister");
      // Hive.registerAdapter(UserAdapter());
      // Debug.info("beforeInit");
      // await Hive.initFlutter();
      // Debug.info("initFlutter");
      // final myLocalDB = await Hive.openBox('myLocalDB');
      // Debug.info("openBox");
      // final data = myLocalDB.get('664ae92a4c770376074bf427');
      // debugPrint("material 12 ${data['dependencyphotos']}");
      // Debug.info("dataFetched");

      http.Client client = http.Client();
      final dto = GenericRemoteDatasourceImplementation(client: client);
      const endpointUploadFile =
          '${Constants.proInventariosBaseAPI}${APIPath.uploadInspectionMedia}';
      const endpointUpdateInspection =
          '${Constants.proInventariosBaseAPI}${APIPath.updateInspections}';

      //List<String> mediaPath = data['dependencyphotos'];

      //try {

      final testData2 = [
        {
          "media-id-62be9d20-1c32-1fe7-9bde-75a007f69e9f":
              '/data/user/0/com.example.fabioo/cache/CAP4464606031746846142.jpg'
        },
        {
          "media-id-659d2c00-1c32-1fe7-9bde-75a007f69e9f":
              '/data/user/0/com.example.fabioo/cache/CAP5107202838084564066.jpg'
        }
      ];

      //List<Map<String, String>> newDataKeys = [];
      ssInsp.syncCurrentStatus = "file_upload_started";
      ssInsp.log("file upload started successfully");

      await Future.wait(syncObj.pathDataKeys.map((e) async {
        // Debug("loop_element", e[e.keys.first]);

        final response = await dto.createRequestMultipart<MediaUploadModel>(
            {'file': e[e.keys.first]!}, endpointUploadFile);
        syncObj.urlDataKeys.add({e.keys.first: response.url});
        Debug("file_upload_response", response.url);

        // .then((value) {
        //   Debug("file_upload_response", value);
        //   // Map<String, dynamic> data = {
        //   //   inputData['inspectionFieldKey']: inputData['inspectionFieldValue']
        //   // };
        // }).onError((error, stackTrace) {
        //   Debug("upload_error", [error, stackTrace]);
        // });

        //dto.putRequest(data, endpoint, id)
      }).toList());
      //   Debug("newDataKeys", newDataKeys);
      // } catch (e) {
      //   Debug("file_uplaod_error", e);
      // } finally {
      //   Debug.info("file_uplaod_final");
      // }
      ssInsp.syncCurrentStatus = "file_upload_successfull";
      ssInsp.log("file upload done successfully");
      // print(StorageService.get().syncCurrentStatus);
      //print(StorageService.get().getLog);

      ssInsp.syncCurrentStatus = "url_replace_started";
      ssInsp.log("url replace started successfully");

      syncObj.recursiveTraverse(dataCopy, type: "replaceUrl");

      ssInsp.syncCurrentStatus = "path_replace_done";
      ssInsp.log("path replace done successfully");

      ssInsp.syncCurrentStatus = "inspection_update_started";
      ssInsp.log("inspection update started");

      /*  Debug("data_copy_after_replace", dataCopy);

    final testData3 = {
      "surveyor": null,
      "_id": null,
      "type": null,
      "approvalstatus": null,
      "uniqueId": null,
      "isdelete": null,
      "status": null,
      "entityId": null,
      "basicinformation": [
        {
          "metertype": "Fascade",
          "reading1": null,
          "reading2": null,
          "notabletoaccess": null,
          "description": null,
          "basic_photos": [
            "https://fabiobucketimages.s3.eu-north-1.amazonaws.com/1716471938203_file_CAP4464606031746846142.jpg",
            "https://fabiobucketimages.s3.eu-north-1.amazonaws.com/1716471938203_file_CAP4464606031746846142.jpg"
          ],
          "_id": null
        }
      ],
      "dependencydescription": "test dependency",
      "dependencyphotos": [
        "https://fabiobucketimages.s3.eu-north-1.amazonaws.com/1716471938203_file_CAP4464606031746846142.jpg",
        "https://fabiobucketimages.s3.eu-north-1.amazonaws.com/1716471938203_file_CAP4464606031746846142.jpg"
      ],
      "dependencies": [
        {
          "name": "test item 1",
          "priorityorder": null,
          "description": "test item desc",
          "dependencies_photos": [
            "https://fabiobucketimages.s3.eu-north-1.amazonaws.com/1716471938203_file_CAP4464606031746846142.jpg"
          ],
          "nonconformities": [
            {
              "dependencies_conformities_photos": [
                "https://fabiobucketimages.s3.eu-north-1.amazonaws.com/1716471938203_file_CAP4464606031746846142.jpg"
              ],
              "description": "test non conf"
            }
          ],
          "areas": [
            {
              "name": "test non conf item 1",
              "condition": null,
              "description": null,
              "areas_photos": []
            }
          ]
        }
      ]
    };
*/
      final updateResponse = await dto.putRequest(
          dataCopy, endpointUpdateInspection, inspectionId,
          authToken: inputData['authToken']);

      ssInsp.syncStatus = "complete";
      ssInsp.syncCurrentStatus = "inspection_update_done";
      ssInsp.log("inspection update done successfully");

      Debug("updateResponse", updateResponse);

      //Sync.clearInspection(inspectionId, data: true);
    } catch (error) {
      ssInsp.syncCurrentStatus = "error";
      ssInsp.log(error.toString());
      Debug("sync_failure_error", error);
      Future.delayed(Duration.zero, () {
        Debug("sync_failure_error", error);
      });
      //return Future.value(false);
    }
    return Future.value(true);
  });
*/
}

//background_task: "[{'taskId': '123', 'filePath': '/path/', 'taskStatus': true},{taskId: 234, filePath: '/path/', taskStatus: true}]"
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Workmanager().initialize(callbackDispatcher, isInDebugMode: true);
  Hive.registerAdapter(UserAdapter());
  await Hive.initFlutter();
  var myLocalDB = await Hive.openBox('myLocalDB');
  Debug.info('Starting services');
  await Get.putAsync(() => StorageService().initStorage());
  await Get.putAsync(() => AuthService().init());
  Debug.info("All services started");
  //final data = myLocalDB.get('664ae92a4c770376074bf427');
  //debugPrint('material__ ${data['dependencyphotos']}');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ],
    );
    return GetMaterialApp(
      title: 'fABIO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      initialRoute: RoutesClass.getHomeRoute(),
      initialBinding: AppBinding(),
      getPages: RoutesClass.routes,
    );
  }
}
/*
import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

void main() => runApp(MaterialApp(home: MyApp()));

const simpleTaskKey = "be.tramckrijte.workmanagerExample.simpleTask";
const rescheduledTaskKey = "be.tramckrijte.workmanagerExample.rescheduledTask";
const failedTaskKey = "be.tramckrijte.workmanagerExample.failedTask";
const simpleDelayedTask = "be.tramckrijte.workmanagerExample.simpleDelayedTask";
const simplePeriodicTask =
    "be.tramckrijte.workmanagerExample.simplePeriodicTask";
const simplePeriodic1HourTask =
    "be.tramckrijte.workmanagerExample.simplePeriodic1HourTask";
const iOSBackgroundAppRefresh =
    "be.tramckrijte.workmanagerExample.iOSBackgroundAppRefresh";
const iOSBackgroundProcessingTask =
    "be.tramckrijte.workmanagerExample.iOSBackgroundProcessingTask";

final List<String> allTasks = [
  simpleTaskKey,
  rescheduledTaskKey,
  failedTaskKey,
  simpleDelayedTask,
  simplePeriodicTask,
  simplePeriodic1HourTask,
  iOSBackgroundAppRefresh,
  iOSBackgroundProcessingTask,
];

// Pragma is mandatory if the App is obfuscated or using Flutter 3.1+
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();

    print("$task started. inputData = $inputData");
    await prefs.setString(task, 'Last ran at: ${DateTime.now().toString()}');

    switch (task) {
      case simpleTaskKey:
        await prefs.setBool("test", true);
        print("Bool from prefs: ${prefs.getBool("test")}");
        break;
      case rescheduledTaskKey:
        final key = inputData!['key']!;
        if (prefs.containsKey('unique-$key')) {
          print('has been running before, task is successful');
          return true;
        } else {
          await prefs.setBool('unique-$key', true);
          print('reschedule task');
          return false;
        }
      case failedTaskKey:
        print('failed task');
        return Future.error('failed');
      case simpleDelayedTask:
        print("$simpleDelayedTask was executed");
        break;
      case simplePeriodicTask:
        print("$simplePeriodicTask was executed");
        break;
      case simplePeriodic1HourTask:
        print("$simplePeriodic1HourTask was executed");
        break;
      case iOSBackgroundAppRefresh:
        // To test, follow the instructions on https://developer.apple.com/documentation/backgroundtasks/starting_and_terminating_tasks_during_development
        // and https://github.com/fluttercommunity/flutter_workmanager/blob/main/IOS_SETUP.md
        Directory? tempDir = await getTemporaryDirectory();
        String? tempPath = tempDir.path;
        print(
            "You can access other plugins in the background, for example Directory.getTemporaryDirectory(): $tempPath");
        break;
      case iOSBackgroundProcessingTask:
        // To test, follow the instructions on https://developer.apple.com/documentation/backgroundtasks/starting_and_terminating_tasks_during_development
        // and https://github.com/fluttercommunity/flutter_workmanager/blob/main/IOS_SETUP.md
        // Processing tasks are started by iOS only when phone is idle, hence
        // you need to manually trigger by following the docs and putting the App to background
        await Future<void>.delayed(Duration(seconds: 40));
        print("$task finished");
        break;
      default:
        return Future.value(false);
    }

    return Future.value(true);
  });
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool workmanagerInitialized = false;
  String _prefsString = "empty";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Flutter WorkManager Example"),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  "Plugin initialization",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                ElevatedButton(
                  child: Text("Start the Flutter background service"),
                  onPressed: () async {
                    if (Platform.isIOS) {
                      // final status = await Permission.backgroundRefresh.status;
                      // if (status != PermissionStatus.granted) {
                      //   _showNoPermission(context, status);
                      //   return;
                      // }
                    }
                    if (!workmanagerInitialized) {
                      Workmanager().initialize(
                        callbackDispatcher,
                        isInDebugMode: true,
                      );
                      setState(() => workmanagerInitialized = true);
                    }
                  },
                ),
                SizedBox(height: 8),
                Text(
                  "Register task",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                //This task runs once.
                //Most likely this will trigger immediately
                ElevatedButton(
                  child: Text("Register OneOff Task"),
                  onPressed: () {
                    Workmanager().registerOneOffTask(
                      simpleTaskKey,
                      simpleTaskKey,
                      inputData: <String, dynamic>{
                        'int': 1,
                        'bool': true,
                        'double': 1.0,
                        'string': 'string',
                        'array': [1, 2, 3],
                      },
                    );
                  },
                ),
                ElevatedButton(
                  child: Text("Register rescheduled Task"),
                  onPressed: () {
                    Workmanager().registerOneOffTask(
                      rescheduledTaskKey,
                      rescheduledTaskKey,
                      inputData: <String, dynamic>{
                        'key': Random().nextInt(64000),
                      },
                    );
                  },
                ),
                ElevatedButton(
                  child: Text("Register failed Task"),
                  onPressed: () {
                    Workmanager().registerOneOffTask(
                      failedTaskKey,
                      failedTaskKey,
                    );
                  },
                ),
                //This task runs once
                //This wait at least 10 seconds before running
                ElevatedButton(
                    child: Text("Register Delayed OneOff Task"),
                    onPressed: () {
                      Workmanager().registerOneOffTask(
                        simpleDelayedTask,
                        simpleDelayedTask,
                        initialDelay: Duration(seconds: 10),
                      );
                    }),
                SizedBox(height: 8),
                Text(
                  "Register periodic task (android only)",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                //This task runs periodically
                //It will wait at least 10 seconds before its first launch
                //Since we have not provided a frequency it will be the default 15 minutes
                ElevatedButton(
                    child: Text("Register Periodic Task (Android)"),
                    onPressed: Platform.isAndroid
                        ? () {
                            Workmanager().registerPeriodicTask(
                              simplePeriodicTask,
                              simplePeriodicTask,
                              initialDelay: Duration(seconds: 10),
                            );
                          }
                        : null),
                //This task runs periodically
                //It will run about every hour
                ElevatedButton(
                    child: Text("Register 1 hour Periodic Task (Android)"),
                    onPressed: Platform.isAndroid
                        ? () {
                            Workmanager().registerPeriodicTask(
                              simplePeriodic1HourTask,
                              simplePeriodic1HourTask,
                              //flexInterval: Duration(minutes: 15),
                              frequency: Duration(hours: 1),
                            );
                          }
                        : null),

                // Currently we cannot provide frequency for iOS, hence it will be
                // minimum 15 minutes after which iOS will reschedule
                ElevatedButton(
                  child: Text('Register Periodic Background App Refresh (iOS)'),
                  onPressed: Platform.isIOS
                      ? () async {
                          if (!workmanagerInitialized) {
                            _showNotInitialized();
                            return;
                          }
                          await Workmanager().registerPeriodicTask(
                            iOSBackgroundAppRefresh,
                            iOSBackgroundAppRefresh,
                            initialDelay: Duration(seconds: 10),
                            inputData: <String, dynamic>{}, //ignored on iOS
                          );
                        }
                      : null,
                ),

                // This task runs only once, to perform a time consuming task at
                // a later time decided by iOS.
                // Processing tasks run only when the device is idle. iOS might
                // terminate any running background processing tasks when the
                // user starts using the device.
                ElevatedButton(
                  child: Text('Register BackgroundProcessingTask (iOS)'),
                  onPressed: Platform.isIOS
                      ? () async {
                          if (!workmanagerInitialized) {
                            _showNotInitialized();
                            return;
                          }
                          // await Workmanager().registerProcessingTask(
                          //   iOSBackgroundProcessingTask,
                          //   iOSBackgroundProcessingTask,
                          //   initialDelay: Duration(seconds: 20),
                          // );
                        }
                      : null,
                ),
                SizedBox(height: 16),
                ElevatedButton(
                    child: Text("isscheduled (Android)"),
                    onPressed: Platform.isAndroid
                        ? () async {
                            // final workInfo =
                            //     await Workmanager().isScheduledByUniqueName(
                            //   simplePeriodicTask,
                            // );
                            // print('isscheduled = $workInfo');
                          }
                        : null),
                SizedBox(height: 8),
                Text(
                  "Task cancellation",
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                ElevatedButton(
                  child: Text("Cancel All"),
                  onPressed: () async {
                    await Workmanager().cancelAll();
                    print('Cancel all tasks completed');
                  },
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  child: Text('Refresh stats'),
                  onPressed: _refreshStats,
                ),
                SizedBox(height: 10),
                SingleChildScrollView(
                  child: Text(
                    'Task run stats:\n'
                    '${workmanagerInitialized ? '' : 'Workmanager not initialized'}'
                    '\n$_prefsString',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Refresh/get saved prefs
  void _refreshStats() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();

    _prefsString = '';
    for (final task in allTasks) {
      _prefsString = '$_prefsString \n$task:\n${prefs.getString(task)}\n';
    }

    if (Platform.isIOS) {
      //Workmanager().printScheduledTasks();
    }

    setState(() {});
  }

  void _showNotInitialized() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Workmanager not initialized'),
          content: Text('Workmanager is not initialized, please initialize'),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  void _showNoPermission(BuildContext context, PermissionStatus hasPermission) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('No permission'),
          content: Text('Background app refresh is disabled, please enable in '
              'App settings. Status ${hasPermission.name}'),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }
}
*/