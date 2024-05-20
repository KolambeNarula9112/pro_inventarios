import 'package:fabioo/clean_architecture/core/utils/bindings/app_binding.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/services/auth_service.dart';
import 'package:fabioo/services/storage_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'model/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Hive.registerAdapter(UserAdapter());
  await Hive.initFlutter();
  var myLocalDB = await Hive.openBox('myLocalDB');
  Debug.info('Starting services');
  await Get.putAsync(() => StorageService().init());
  await Get.putAsync(() => AuthService().init());
  Debug.info("All services started");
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
