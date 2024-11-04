import 'dart:async';
import 'package:fabioo/api_path.dart';
import 'package:fabioo/clean_architecture/core/utils/bindings/app_binding.dart';
import 'package:fabioo/clean_architecture/core/utils/case.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/generic_remote_datasource.dart';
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
import 'package:google_translate/components/google_translate.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logging/logging.dart';
import 'package:syncfusion_localizations/syncfusion_localizations.dart';
import 'package:workmanager/workmanager.dart';
import 'clean_architecture/core/utils/connection_util.dart';
import 'firebase_options.dart';
import 'model/login.dart';
import 'package:deepcopy/deepcopy.dart';
import 'package:http/http.dart' as http;
import 'package:logging_to_logcat/logging_to_logcat.dart';
import 'package:json_store/json_store.dart';
import 'package:firebase_database/firebase_database.dart';
//mongodb+srv://arpita:SZFWk0CfHReDkQD3@cluster0.pcjxw.mongodb.net/fabio?retryWrites=true&w=majority
@pragma('vm:entry-point')
void callbackDispatcher() {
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

        Debug("inspectionInCase", [inspectionId, dataCopy]);

        Log.ws(inspectionId, "complete");
        Log.wcs(inspectionId, "inspection_update_done");
        Log.wl(inspectionId, "inspection update done successfully");
      } else {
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

        await Hand.put('${inspectionId}_up_time', DateTime.now().toString());
        Debug("updateResponse", updateResponse);
      }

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
    if (inputData['evenType'] == 'sync') {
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

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  Debug('Handling a background message', message);
}

void main() async {
  initLogging();
  WidgetsFlutterBinding.ensureInitialized();
  GoogleTranslate.initialize(
    apiKey: "AIzaSyDVxUdeRWdzTbgkXWjgiR_dF59PxVhXS8M",
    sourceLanguage: "en",
    targetLanguage: "pt",
  );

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
  await Get.putAsync(() => AuthService().init(token));
  Debug.info("All services started");
  final translationProvider = TranslationProvider();
  final translations = await translationProvider.getTranslations();
  Debug("translation_fetched", translations);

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
