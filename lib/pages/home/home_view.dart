// lib/home/home_view.dart

import 'package:fabioo/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome to my awesome App!',
                style: context.textTheme
                    .headline5, // context is made available by the get package
              ),
              const SizedBox(
                height: 16.0,
              ),
              ElevatedButton(
                onPressed: () {
                  Get.offAndToNamed(RoutesClass.premiumArea);
                },
                child: const Text('GO TO PREMIUM AREA'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
