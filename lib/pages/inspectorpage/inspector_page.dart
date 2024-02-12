import 'package:fabioo/pages/inspectorpage/inprogress/inprogress.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import 'inspection_controller.dart';

class Inspector extends StatelessWidget {
  final InspectorController controller = Get.put(InspectorController());

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return MaterialApp(
      home: Scaffold(
        drawer: const MyDrawer(),
        appBar: AppBar(
          title: Row(
            children: [
              Text(
                "Inspections",
                style: TextConstants.bodyTextStyle4.copyWith(
                  fontSize: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.022 * screenWidth
                      : 0.05 * screenWidth,
                ),
                // style: TextStyle(
                // fontSize: MediaQuery.of(context).size.shortestSide < 600
                //     ? 0.022 * screenWidth
                //     : 0.05 * screenWidth,
                //   fontWeight: FontWeight.w700,
                // ),
              ),
              SizedBox(width: 0.02 * screenWidth),
              //Searchfield
              Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.48 * screenWidth
                    : 0.05 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.075 * screenHeight
                    : 0.05 * screenHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: AppColors.searchfield.withOpacity(0.2),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 0.007 * screenWidth,
                    left: 0.02 * screenWidth,
                  ),
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "Search.....",
                      suffixIcon: Image.asset(
                        'assets/search.png',
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.01 * screenWidth
                            : 0.05 * screenWidth,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.5 * screenHeight
                            : 0.05 * screenHeight,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal:
                            MediaQuery.of(context).size.shortestSide < 600
                                ? 0.001 * screenWidth
                                : 0.03 * screenWidth,
                        vertical: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.011 * screenWidth
                            : 0.03 * screenWidth,
                      ),
                    ),
                    style: TextConstants.headingTextStyle1.copyWith(
                      color: AppColors.searchfield.withOpacity(0.5),
                      fontSize: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.022 * screenWidth
                          : 0.05 * screenWidth,
                    ),
                    // style: TextStyle(
                    // color: AppColors.searchfield.withOpacity(0.5),
                    // fontWeight: FontWeight.w400,
                    // fontSize: MediaQuery.of(context).size.shortestSide < 600
                    //     ? 0.022 * screenWidth
                    //     : 0.05 * screenWidth,
                    // ),
                  ),
                ),
              ),
              //button
              SizedBox(width: 0.025 * screenWidth),
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.13 * screenWidth
                      : 0.05 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.075 * screenHeight
                      : 0.05 * screenHeight,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: AppColors.primary,
                  ),
                  child: Text(
                    "Create New",
                    style: TextConstants.headingTextStyle4.copyWith(
                      fontSize: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.015 * screenWidth
                          : 0.05 * screenWidth,
                    ),
                    // style: TextStyle(
                    //   fontWeight: FontWeight.w700,
                    //   // fontSize: 12
                    // fontSize: MediaQuery.of(context).size.shortestSide < 600
                    //     ? 0.015 * screenWidth
                    //     : 0.05 * screenWidth,
                    // ),
                  ),
                ),
              ),
              //Notifications
              SizedBox(width: 0.025 * screenWidth),
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.04 * screenWidth
                      : 0.05 * screenWidth,
                  height: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.08 * screenHeight
                      : 0.05 * screenHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: AppColors.primary.withOpacity(
                      0.2,
                    ),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed(RoutesClass.notification);
                    },
                    child: Image.asset(
                      'assets/notifications.png',
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        body: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: 0.02 * screenWidth,
                      top: 0.02 * screenWidth,
                      bottom: 0.01 * screenWidth,
                    ),
                    child: Container(
                      width: MediaQuery.of(context).size.shortestSide < 600
                          ? 0.83 * screenWidth
                          : 0.05 * screenWidth,
                      height: (MediaQuery.of(context).size.shortestSide < 600)
                          ? 0.05 * screenWidth
                          : 0.2 * screenWidth,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: AppColors.primary.withOpacity(0.2),
                        border: Border.all(color: AppColors.primary),
                      ),
                      child: TabBar(
                        indicator: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                        tabs: const [
                          Tab(
                            text: "In Progress",
                          ),
                          Tab(
                            text: "Finalized",
                          ),
                          Tab(
                            text: "Templates",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    // In Progress Tab
                    const Inprogress(),
                    // Finalized Tab
                    Container(
                      color: Colors.blue, // Replace with your content
                      child: const Center(
                        child: Text("Finalized Content"),
                      ),
                    ),
                    // Templates Tab
                    Container(
                      color: Colors.green, // Replace with your content
                      child: const Center(
                        child: Text("Templates Content"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
