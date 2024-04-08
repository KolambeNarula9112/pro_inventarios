import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/common_drawer.dart';
import 'package:fabioo/widgets/drawer/drawer.dart';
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
      drawer:  const CommonDrawer(),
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
            Text(
              "Notification",
              style: TextConstants.bodyTextStyle4.copyWith(
                //fontSize: 18,
                fontSize: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.025 * screenWidth
                    : 0.05 * screenWidth,
              ),
              // style: TextStyle(
              //   fontWeight: FontWeight.w700,
              //   fontSize: 18,
              // ),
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
                            text: TextSpan(
                              children: [
                                TextSpan(
                                    text: "Lorem Ipsum is simply",
                                    style: TextConstants.headingTextStyle5
                                        .copyWith(
                                      fontSize: MediaQuery.of(context)
                                                  .size
                                                  .shortestSide <
                                              600
                                          ? 0.014 * screenWidth
                                          : 0.05 * screenWidth,
                                    )
                                    // style: TextStyle(
                                    //   fontSize: 12,
                                    //   color: AppColors.text,
                                    //   fontWeight: FontWeight.w700,
                                    // ),
                                    ),
                                TextSpan(
                                    text:
                                        " Lorem Ipsum is simply dummy text of the printing and typesetting \nindustry. Lorem Ipsum has been the industry's",
                                    style: TextConstants.headingTextStyle2
                                        .copyWith(
                                      fontSize: MediaQuery.of(context)
                                                  .size
                                                  .shortestSide <
                                              600
                                          ? 0.0135 * screenWidth
                                          : 0.05 * screenWidth,
                                    )
                                    // style: TextStyle(
                                    //   fontSize: 12,
                                    //   color: AppColors.text,
                                    //   fontWeight: FontWeight.w400,
                                    // ),
                                    ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Transform.translate(
                      offset: const Offset(-20, 18),
                      child: Text(
                        "4:43 PM, 10, Oct, 2023",
                        style: TextConstants.subheadingTextStyle2.copyWith(
                          fontSize: 10,
                        ),
                        // style: TextStyle(
                        //   fontSize: 10,
                        //   color: AppColors.text,
                        // ),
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
