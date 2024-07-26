import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../theme/color.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/drawer/drawer.dart';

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
      drawer: const CommonDrawer(),
      appBar: AppBar(
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                Get.back(); // Use Get.back() to navigate back
              },
              child: Image.asset(
                "assets/back_arrow.png",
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
              width: 380,
            ),
            GestureDetector(
              onTap: () {
                //  Get.toNamed(RoutesClass.support);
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
      body: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.shortestSide < 600
                ? 1 * screenWidth
                : 1 * screenWidth,
            height: MediaQuery.of(context).size.shortestSide < 600
                ? 0.001 * screenHeight
                : 0.05 * screenHeight,
            color: AppColors.line,
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: 673,
            height: 260,
            //color: Colors.green,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: AppColors.line),
              color: AppColors.container,
            ),
            child: Column(
              children: [
                Container(
                  width: 673,
                  height: 60,
                  //color: Colors.red,
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 30.0),
                        child: Icon(
                          Icons.call,
                          size: 23,
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      const Text(
                        "+91 987 456 332 0",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 30),
                        child: Image.asset(
                          'assets/Whatsapp.png',
                          height: 30,
                          width: 30,
                        ),
                      )
                    ],
                  ),
                ),
                const Divider(),
                Container(
                  width: 673,
                  height: 60,
                  child: const Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 30.0),
                        child: Icon(
                          Icons.mail,
                          size: 23,
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Text(
                        "infofabio@gmail.com",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                Container(
                  width: 673,
                  height: 60,
                  child: const Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 30.0),
                        child: Icon(
                          Icons.place,
                          size: 23,
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Text(
                        "B /11,2nd Flr, B Wing, Hanuman Terrace Ii, Tara Temple \nLane,laminton Road, Nr Laxmi Narayan Temple,",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
