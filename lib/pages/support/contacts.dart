import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../theme/color.dart';
import '../../widgets/drawer.dart';

class Contact extends StatefulWidget {
  const Contact({super.key});

  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      drawer: const MyDrawer(),
      appBar: AppBar(
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Get.back(); // Use Get.back() to navigate back
              },
              child: Image.asset(
                "assets/backarrow.png",
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.04 * screenWidth
                    : 0.05 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.04 * screenHeight
                    : 0.05 * screenHeight,
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            const Text(
              "Support",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(
              width: 400,
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(RoutesClass.support);
              },
              child: Container(
                width: 70,
                height: 26,
                //color: AppColors.primary.withOpacity(0.2),
                child: Center(
                  child: GestureDetector(
                    child: const Text(
                      "FAQ's",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 15,
            ),
            Container(
              width: 90,
              height: 30,
              color: AppColors.primary.withOpacity(0.2),
              child: Center(
                child: GestureDetector(
                  onTap: () {},
                  child: const Text(
                    "Contacts",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
