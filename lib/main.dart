import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/bindings/app_binding.dart';
import 'package:fabioo/clean_architecture/core/utils/case.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
//import 'package:fabioo/clean_architecture/core/utils/hive.dart';
import 'package:fabioo/clean_architecture/core/utils/log.dart';
import 'package:fabioo/clean_architecture/features/media_upload/data/model/media_upload_model.dart';
import 'package:fabioo/clean_architecture/features/media_upload/utils/sync.dart';
import 'package:fabioo/clean_architecture/features/translation/app_translations.dart';
import 'package:fabioo/clean_architecture/features/translation/translation_provider.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/services/storage_service.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logging/logging.dart';
import 'package:syncfusion_localizations/syncfusion_localizations.dart';
import 'package:workmanager/workmanager.dart';
import 'clean_architecture/core/utils/connection_util.dart';
import 'clean_architecture/features/characteristics_master/presentation/controllers/characteristics_master.dart';
import 'firebase_options.dart';
import 'model/login.dart';
import 'package:deepcopy/deepcopy.dart';
import 'package:http/http.dart' as http;
import 'package:logging_to_logcat/logging_to_logcat.dart';
import 'package:json_store/json_store.dart';
import 'package:firebase_database/firebase_database.dart';

// https://stackoverflow.com/questions/49648022/check-whether-there-is-an-internet-connection-available-on-flutter-app?page=2&tab=scoredesc#tab-top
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
  /*
  Workmanager().executeTask((task, inputData) async {
    try {
      String inspectionId = inputData!['inspectionId'];
      Debug.info("beforeRegister");
      Hive.registerAdapter(UserAdapter());
      Debug.info("beforeInit");
      await Hive.initFlutter();
      Debug.info("initFlutter");
      final box = await Hive.openBox('myLocalDB');
      Debug("hive_box", inspectionId);
      Debug.info("openBox");
      await box.delete(inspectionId);
      await Sync.clearInspection(inspectionId);
      return Future.value(true);
    } catch (error) {
      Debug.info(error.toString());
      return Future.value(true);
    }
  });
*/

  Workmanager().executeTask((task, inputData) async {
    initLogging();
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    // Your background task logic goes here
    Debug.info("Background task is running");

    String inspectionId = inputData!['inspectionId'];

    try {
      await Log.reset(inspectionId);
      await Log.ws(inspectionId, "sync_inprocess");
      await Log.wcs(inspectionId, "sync_inprocess");
      await Log.wl(inspectionId, "sync started successfully");

      Debug("inspectionId", inspectionId);
      JsonStore jsonStore = JsonStore(dbName: 'pro_inventarios_inspection');
      Map<dynamic, dynamic> inspectionData =
          await jsonStore.getItem('inspectionData') ?? {};
      Debug("back_inspection_data", inspectionData);
      if (inspectionData.isEmpty) {
        await Log.ws(inspectionId, "complete");
        await Log.wcs(inspectionId, "inspection_data_empty");
        await Log.wl(inspectionId, "no inspection data found");
        Debug.info("no inspection data found");
        return Future.value(true);
      }
      Debug("inspectionInputData", [
        //  jsonDecode(inputData['inspectionData']),
        inputData['inspectionData'].runtimeType
      ]);

      //return Future.value(true);
      Sync syncObj = Sync();

      await Log.wcs(inspectionId, "path_replace_started");
      await Log.wl(inspectionId, "path replace started successfully");
      Debug.info("deep_copy_1");
      Map<dynamic, dynamic> dataCopy = inspectionData.deepcopy();
      Debug("deep_copy_2", dataCopy);
      await Hand.openBox('myLocalDB');
      await Case.prefs.reload();
      http.Client client = http.Client();
      final dto = GenericRemoteDatasourceImplementation(client: client);
      final inspectionUpTime =
          Hand.get('${inspectionId}_up_time'); // last sync upload time
      final inspectionDownTime =
          Hand.get('${inspectionId}_down_time'); // last sync download time
      // checkout, conference and additional need to download first then upload
      DatabaseReference ref = FirebaseDatabase.instance.ref();
      if ((inputData['inspectionType'] == 'check-out' &&
              inspectionDownTime == null) ||
          (inputData['inspectionType'] == 'conference' &&
              inspectionDownTime == null) ||
          (inputData['inspectionType'] == 'additional' &&
              inspectionDownTime == null)) {
        syncObj.recursiveTraverse(dataCopy, type: "downloadCreateKey");
        await Log.wcs(inspectionId, "url_replace_done");
        await Log.wl(inspectionId, "url replace done successfully");
        Debug("data_keys", syncObj.downloadPathDataKeys);
        Debug("data_copy", dataCopy);
        //Debug("inspection_data_after_replace_", dataCopy);

        Log.wcs(inspectionId, "file_download_started");
        Log.wl(inspectionId, "file download started successfully");
        int counter = 0;
        final total = syncObj.downloadUrlDataKeys.length;
        await Future.wait(syncObj.downloadUrlDataKeys.map((e) async {
          String mediaPath = await syncObj.downloadAndSaveFileToUploadDirectory(
              e.values.first, inspectionData['_id']);
          syncObj.urlDataKeys.add({e.keys.first: mediaPath});
          Debug("inspection_data_after", inspectionData);
          counter++;
          int percentage = (counter * 100 / total).floor();
          Debug("sync_percentage_background", percentage);
          ref.child("sync_percentage").set({inspectionId: percentage});
        }));

        Log.wcs(inspectionId, "file_download_successfully");
        Log.wl(inspectionId, "file download done successfully");

        Log.wcs(inspectionId, "path_replace_started");
        Log.wl(inspectionId, "path replace started successfully");

        syncObj.recursiveTraverse(dataCopy, type: "replaceUrl");

        //save inspection locally
        await Hand.put(inspectionId, dataCopy);

        await Hand.put('${inspectionId}_down_time', DateTime.now().toString());

        //final insp = Hand.get(inspectionId);

        Debug("inspectionInCase", [inspectionId, dataCopy]);

        Log.ws(inspectionId, "complete");
        Log.wcs(inspectionId, "inspection_update_done");
        Log.wl(inspectionId, "inspection update done successfully");
      } else {
        // Debug("inspectionType",
        //     [inspectionDownTime, inputData['inspectionType'], "else"]);
        // return Future.value(true);
        syncObj.recursiveTraverse(dataCopy);
        await Log.wcs(inspectionId, "path_replace_done");
        await Log.wl(inspectionId, "path replace done successfully");
        Debug("data_keys", syncObj.pathDataKeys);
        Debug("data_copy", dataCopy);

        const endpointUploadFile =
            '${Constants.proInventariosBaseAPI}${APIPath.uploadInspectionMedia}';
        const endpointUpdateInspection =
            '${Constants.proInventariosBaseAPI}${APIPath.updateInspections}';

        Log.wcs(inspectionId, "file_upload_started");
        Log.wl(inspectionId, "file upload started successfully");
        int counter = 0;
        final total = syncObj.pathDataKeys.length;
        await Future.wait(syncObj.pathDataKeys.map((e) async {
          final response = await dto.createRequestMultipart<MediaUploadModel>(
              {'file': e[e.keys.first]!}, endpointUploadFile);
          syncObj.urlDataKeys.add({e.keys.first: response.url});
          Debug("file_upload_response", response.url);
          int percentage = (counter * 100 / total).floor();
          Debug("sync_percentage_background", percentage);
          ref.child("sync_percentage").set({inspectionId: percentage});
          counter++;
        }).toList());

        Log.wcs(inspectionId, "file_upload_successfully");
        Log.wl(inspectionId, "file upload done successfully");

        Log.wcs(inspectionId, "url_replace_started");
        Log.wl(inspectionId, "url replace started successfully");

        syncObj.recursiveTraverse(dataCopy, type: "replaceUrl");

        Log.wcs(inspectionId, "url_replace_done");
        Log.wl(inspectionId, "url replace done successfully");

        Log.wcs(inspectionId, "inspection_update_started");
        Log.wl(inspectionId, "inspection update started");

        if (dataCopy['propertyId'] != null && dataCopy['propertyId'].isEmpty) {
          dataCopy.remove('propertyId');
        }
        final updateResponse = await dto.putRequest(
            dataCopy, endpointUpdateInspection, inspectionId,
            authToken: inputData['authToken']);

        Log.ws(inspectionId, "complete");
        Log.wcs(inspectionId, "inspection_update_done");
        Log.wl(inspectionId, "inspection update done successfully");

        // Debug.info(
        //     DateTime.parse(jsonDecode(jsonEncode(DateTime.now().toString()))).month.toString());
        await Hand.put('${inspectionId}_up_time', DateTime.now().toString());
        Debug("updateResponse", updateResponse);
      }

      // Debug.info("beforeRegister");
      // Hive.registerAdapter(UserAdapter());
      // Debug.info("beforeInit");
      // await Hive.initFlutter();
      // Debug.info("initFlutter");
      // final box = await Hive.openBox('myLocalDB');
      // Debug.info("openBox");
      // await box.delete(inspectionId);
      // await Sync.clearInspection(inspectionId);
      jsonStore.deleteItem(inspectionId);
    } catch (error) {
      Log.ws(inspectionId, "error");
      Log.wcs(inspectionId, "sync_failure");
      Log.wl(inspectionId, error.toString());
      Debug("sync_failure_error", error);
      Future.delayed(Duration.zero, () {
        Debug("sync_failure_error", error);
      });
      //return Future.value(false);
    }
    DatabaseReference ref = FirebaseDatabase.instance.ref();
    if(inputData['evenType'] == 'sync') {
      ref.child("sync_done").set({inspectionId: 0});
    } else {
      ref.child("final_done").set({inspectionId: 0});
    }

    return Future.value(true);
  });
}

Future initLogging() async {
  Logger.root.activateLogcat();
  Logger.root.level = Level.ALL;
}

/*
void main() => runApp(const MyApp1());

class MyApp1 extends StatelessWidget {
  const MyApp1({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(useMaterial3: true),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var value = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: const Text(''),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Flexible(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BeforeAfter(
                    value: value,
                    width: 500,
                    before: Image.asset(
                      'assets/after.jpg',
                    ),
                    after: Image.asset(
                      'assets/before.jpeg',
                    ),
                    onValueChanged: (value) {
                      setState(() => this.value = value);
                    },
                  ),
                ),
              ),
            ),
            // const SizedBox(height: 20),
            // Flexible(
            //   child: Padding(
            //     padding: const EdgeInsets.all(8.0),
            //     child: ClipRRect(
            //       borderRadius: BorderRadius.circular(20),
            //       child: BeforeAfter(
            //         value: value,
            //         before: Image.asset('assets/background111.png'),
            //         after: Image.asset('assets/background111.png'),
            //         direction: SliderDirection.vertical,
            //         onValueChanged: (value) {
            //           setState(() => this.value = value);
            //         },
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
*/

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  Debug('Handling a background message', message);
}

void main() async {
  initLogging();
  WidgetsFlutterBinding.ensureInitialized();

  //Create instance
  ConnectionUtil connectionStatus = ConnectionUtil.getInstance();
  Debug("connectionStatus", connectionStatus.hasConnection);
  //Initialize
  connectionStatus.initialize();

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  String? token = await FirebaseMessaging.instance.getToken();
  Debug("fcm_token", token);
  Workmanager().initialize(callbackDispatcher, isInDebugMode: true);
  Hive.registerAdapter(UserAdapter());
  await Hive.initFlutter();
  var myLocalDB = await Hive.openBox('myLocalDB');
  await Hand.openBox('myLocalDB');
  Debug.info('Starting services');
  await Get.putAsync(() => StorageService().initStorage());
  await Get.putAsync(() => AuthService().init());
  //Get.put(() => CharacteristicsMasterController());
  Debug.info("All services started");
  final translationProvider = TranslationProvider();
  final translations = await translationProvider.getTranslations();
  Debug("translation_fetched", translations);
  //final data = myLocalDB.get('664ae92a4c770376074bf427');
  //debugPrint('material__ ${data['dependencyphotos']}');
  runApp(MyApp(translations: translations!));
}

class MyApp extends StatelessWidget {
  final AppTranslations translations;
  const MyApp({super.key, required this.translations});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations(
      [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ],
    );
    String locale = Constants.myLocalDB.get(Constants.languageSelected) ??
        Constants.defaultLanguage;
    return GetMaterialApp(
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        SfGlobalLocalizations.delegate
      ],
      translations: translations,
      locale: Locale(locale),
      fallbackLocale: Locale(Constants.fallbackLanguage),
      title: "fABIO",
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
