import 'package:fabioo/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/drawer.dart';

class Dependencies extends StatefulWidget {
  const Dependencies({super.key});

  @override
  State<Dependencies> createState() => _DependenciesState();
}

class _DependenciesState extends State<Dependencies> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Get.toNamed(RoutesClass.dependency);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: const MyDrawer(),
    );
  }
}
