import 'package:fabioo/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../theme/color.dart';
import '../../widgets/drawer/drawer.dart';

class Support extends StatefulWidget {
  const Support({Key? key});

  @override
  State<Support> createState() => _SupportState();
}

class _SupportState extends State<Support> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      drawer:  MyDrawer(),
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
              width: 400,
            ),
            Container(
              width: 70,
              height: 26,
              color: AppColors.primary.withOpacity(0.2),
              child: const Center(
                child: Text(
                  "FAQ's",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            Container(
              width: 76,
              height: 18,
              // color: Colors.red,
              child:  Center(
                child: GestureDetector(
                   onTap: () {
                         Get.toNamed(RoutesClass.contact);
                    },
                  child: const Text(
                    "Contacts",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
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
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 675,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  color: AppColors.container,
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: const Row(
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 15, left: 15),
                          child: Text(
                            "Lorem Ipsum is simply dummy text of the printing and typesetting?",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // const SizedBox(
            //   height: 5,
            // ),
            Padding(
              padding: const EdgeInsets.only(top: 10, left: 70),
              child: Row(
                children: [
                  Container(
                    width: 673,
                    height: 85,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: AppColors.container,
                      border: Border.all(
                        color: AppColors.line,
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.only(left: 15, top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Lorem Ipsum is simply dummy text of the printing and typesetting?",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                              height: 10), // Add some space between the texts
                          Text(
                            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been industry's standard \ndummy text ever since the 1500s, when an unknown printer took a galley",
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 675,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.container,
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: const Row(
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 15, left: 15),
                          child: Text(
                            "Lorem Ipsum is simply dummy text of the printing and typesetting?",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 675,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.container,
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: const Row(
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 15, left: 15),
                          child: Text(
                            "Lorem Ipsum is simply dummy text of the printing and typesetting?",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 675,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  color: AppColors.container,
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: const Row(
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 15, left: 15),
                          child: Text(
                            "Lorem Ipsum is simply dummy text of the printing and typesetting?",
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: 360,
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}
