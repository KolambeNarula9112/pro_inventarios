import 'package:fabioo/widgets/drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../theme/color.dart';
import '../../widgets/tab.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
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
              "Notification",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
          ],
        ),
      ),
      drawerScrimColor: Colors.black.withOpacity(0.4),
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
                width: 650,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.red,
                        backgroundImage: AssetImage(
                          "assets/profile_pic.png",
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10),
                          child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: "Lorem Ipsum is simply",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      " Lorem Ipsum is simply dummy text of the printing and typesetting \nindustry. Lorem Ipsum has been the industry's",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Transform.translate(
                      offset: const Offset(-20, 18),
                      child: const Text(
                        "4:43 PM, 10, Oct, 2023",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 650,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.red,
                        backgroundImage: AssetImage(
                          "assets/profile_pic.png",
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10),
                          child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: "Lorem Ipsum is simply",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      " Lorem Ipsum is simply dummy text of the printing and typesetting \nindustry. Lorem Ipsum has been the industry's",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Transform.translate(
                      offset: const Offset(-20, 18),
                      child: const Text(
                        "4:43 PM, 10, Oct, 2023",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 650,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.red,
                        backgroundImage: AssetImage(
                          "assets/profile_pic.png",
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10),
                          child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: "Lorem Ipsum is simply",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      " Lorem Ipsum is simply dummy text of the printing and typesetting \nindustry. Lorem Ipsum has been the industry's",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Transform.translate(
                      offset: const Offset(-20, 18),
                      child: const Text(
                        "4:43 PM, 10, Oct, 2023",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 650,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.red,
                        backgroundImage: AssetImage(
                          "assets/profile_pic.png",
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10),
                          child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: "Lorem Ipsum is simply",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      " Lorem Ipsum is simply dummy text of the printing and typesetting \nindustry. Lorem Ipsum has been the industry's",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Transform.translate(
                      offset: const Offset(-20, 18),
                      child: const Text(
                        "4:43 PM, 10, Oct, 2023",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                width: 650,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    5,
                  ),
                  border: Border.all(
                    color: AppColors.line,
                  ),
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.red,
                        backgroundImage: AssetImage(
                          "assets/profile_pic.png",
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10),
                          child: RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: "Lorem Ipsum is simply",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      " Lorem Ipsum is simply dummy text of the printing and typesetting \nindustry. Lorem Ipsum has been the industry's",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Transform.translate(
                      offset: const Offset(-20, 18),
                      child: const Text(
                        "4:43 PM, 10, Oct, 2023",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
