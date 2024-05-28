import 'package:fabioo/theme/theme.dart';
//import 'package:fabioo/widgets/colors.dart';
import 'package:fabioo/widgets/common_drawer.dart';
import 'package:fabioo/widgets/drawer/drawer.dart';
import 'package:fabioo/widgets/tags.dart';
import 'package:fabioo/widgets/text_style.dart';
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
  List notificationList = [
    {
      'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    },
    // {
    //   'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    // },
    // {
    //   'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    // },
    // {
    //   'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    // },
    // {
    //   'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    // },
    // {
    //   'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    // },
    // {
    //   'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    // },
    // {
    //   'title': 'Lorem Ipsum is simply dummy text of the printing and typesetting?',
    // },
  ];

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
           hGap(20),
            Text(
              "Notification",
              style: setTextStyle(18, FontWeight.w700),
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
            SizedBox(
              width: MediaQuery.of(context).size.shortestSide < 600
                  ? .88 * screenWidth
                  : .88 * screenWidth,
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: notificationList.length,
                itemBuilder: (context,index){
                  final notificationItem = notificationList[index];
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5,),
                        border: Border.all(color: AppColors.line,),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: appColorGrey,
                            backgroundImage: const AssetImage("assets/profile_pic.png",),
                          ),
                          Flexible(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 10, left: 10),
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                            text: "Lorem Ipsum is simply",
                                            // style: TextConstants.headingTextStyle5
                                            //     .copyWith(
                                            //   fontSize: MediaQuery.of(context)
                                            //       .size
                                            //       .shortestSide <
                                            //       600
                                            //       ? 0.014 * screenWidth
                                            //       : 0.05 * screenWidth,
                                            // )
                                          style: setTextStyle(12, FontWeight.w700),
                                        ),
                                        TextSpan(
                                            text:
                                            " Lorem Ipsum is simply dummy text of the printing and "
                                                "typesetting industry. Lorem Ipsum has been the "
                                                "industry's industry. Lorem Ipsum has been the",
                                            // style: TextConstants.headingTextStyle2
                                            //     .copyWith(
                                            //   fontSize: MediaQuery.of(context)
                                            //       .size
                                            //       .shortestSide <
                                            //       600
                                            //       ? 0.0135 * screenWidth
                                            //       : 0.05 * screenWidth,
                                            // )
                                          style: setTextStyle(12, FontWeight.w400),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional.topEnd,
                                  child: Text(
                                    "4:43 PM, 10, Oct, 2023",
                                    style:setTextStyle(10, FontWeight.w400),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },

              ),
            )

          ],
        ),
      ),
    );
  }
}
