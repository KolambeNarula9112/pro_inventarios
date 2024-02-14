import 'package:fabioo/component/popupmenu/popup_dependency.dart';
import 'package:fabioo/pages/tabpages/Dependencies/addnew.dart';
import 'package:fabioo/pages/tabpages/Dependencies/saletv.dart';
import 'package:fabioo/routes.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_widget_cache.dart';

import '../../../component/camera/camera_modeule.dart';
import '../../../widgets/appbar.dart';
import '../../../widgets/drawer/drawer.dart';

class Dependencies extends StatefulWidget {
  const Dependencies({super.key});

  @override
  State<Dependencies> createState() => _DependenciesState();
}

class _DependenciesState extends State<Dependencies> {
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance!.addPostFrameCallback((_) {
  //     // Replace Get.toNamed() with your navigation logic
  //     Get.toNamed(RoutesClass.dependency);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: const MyAppBar(
        title: "",
      ),
      drawer:  MyDrawer(),
      body: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.shortestSide < 600
                ? 0.001 * MediaQuery.of(context).size.height
                : 0.05 * MediaQuery.of(context).size.height,
            color: AppColors.line,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: 0.09 * screenWidth,
                        ),
                        child: Container(
                          width: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.6 * screenWidth
                              : 0.05 * screenWidth,
                          height: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.075 * screenHeight
                              : 0.05 * screenHeight,
                          // color: Colors.green,
                          child: Text(
                            "Description",
                            style: TextConstants.headingTextStyle3.copyWith(
                                fontSize: 0.015 * screenWidth,
                                color: AppColors.text),
                            // style: TextStyle(
                            //   fontSize: 0.015 * screenWidth,
                            //   fontWeight: FontWeight.w600,
                            //   color: Colors.black,
                            // ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: 0.09 * screenWidth,
                        ),
                        child: Stack(
                          children: [
                            Container(
                              width:
                                  MediaQuery.of(context).size.shortestSide < 600
                                      ? 0.6 * screenWidth
                                      : 0.05 * screenWidth,
                              height:
                                  MediaQuery.of(context).size.shortestSide < 600
                                      ? 0.18 * screenHeight
                                      : 0.05 * screenHeight,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                border: Border.all(
                                  color: AppColors.divider.withOpacity(0.5),
                                ),
                              ),
                              child: TextField(
                                maxLines: 4,
                                minLines: 3,
                                decoration: InputDecoration(
                                  hintText: 'Write Description',
                                  hintStyle: TextConstants.subheadingTextStyle1
                                      .copyWith(
                                    fontSize: 0.012 * screenWidth,
                                    color: AppColors.text.withOpacity(0.3),
                                  ),
                                  // hintStyle: TextStyle(
                                  //   fontSize: 10,
                                  //   fontWeight: FontWeight.w400,
                                  //   color: AppColors.text.withOpacity(0.3),
                                  // ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.only(
                                    left: 0.01 * screenWidth,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: 0.09 * screenWidth,
                          top: 0.005 * screenHeight,
                        ),
                        child: Container(
                          width: MediaQuery.of(context).size.shortestSide < 600
                              ? 0.625 * screenWidth
                              : 0.05 * screenWidth,
                          // width: 510,
                          //color: Colors.amber,
                          child: CameraModule(),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 0.05 * screenWidth,
                  ),
                  Column(
                    children: [
                      Container(
                        color: AppColors.dependency,
                        // width: 180,
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.235 * screenWidth
                            : 0.05 * screenWidth,
                        height: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.9 * screenHeight
                            : 0.05 * screenHeight,
                        //height: 350,
                        child: ListView(
                          children: [
                            ListTile(
                              contentPadding: EdgeInsetsDirectional.symmetric(
                                horizontal: 0.02 * screenWidth,
                                vertical: -0.2 * screenHeight,
                              ),
                              visualDensity: const VisualDensity(
                                horizontal: 0,
                                vertical: -4,
                              ),
                              title: GestureDetector(
                                onTap: () {
                                  PopupMenuWidget.showPopupMenu(context);
                                },
                                child: Text(
                                  'Dependencies',
                                  style:
                                      TextConstants.headingTextStyle3.copyWith(
                                    fontSize: 0.018 * screenWidth,
                                    color: AppColors.white,
                                  ),
                                  // style: TextStyle(
                                  //   color: AppColors.white,
                                  //   fontSize: 16,
                                  //   fontWeight: FontWeight.w700,
                                  // ),
                                ),
                              ),
                              trailing: Image.asset(
                                "assets/navigation.png",
                                height: 0.1 * screenHeight,
                                width: 0.02 * screenWidth,
                              ),
                            ),
                            const Divider(
                              color: AppColors.white,
                              height: 0,
                            ),
                            ListTile(
                              visualDensity: const VisualDensity(
                                horizontal: 0,
                                vertical: -4,
                              ),
                              title: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const SaleTVPage(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Sale TV',
                                  style: TextConstants.subheadingTextStyle1
                                      .copyWith(
                                          color: AppColors.white,
                                          fontSize: 0.015 * screenWidth),
                                  // style: TextStyle(
                                  //   color: AppColors.white,
                                  //   fontSize: 12,
                                  //   fontWeight: FontWeight.w400,
                                  // ),
                                ),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                size: 0.015 * screenWidth,
                                color: AppColors.white,
                              ),
                            ),
                            const Divider(
                              color: AppColors.white,
                              height: 0,
                            ),
                            ListTile(
                              visualDensity: const VisualDensity(
                                horizontal: 0,
                                vertical: -4,
                              ),
                              title: Text(
                                'Bedroom 2',
                                style: TextConstants.subheadingTextStyle1
                                    .copyWith(
                                        color: AppColors.white,
                                        fontSize: 0.015 * screenWidth),
                                // style: TextStyle(
                                //   color: AppColors.white,
                                //   fontSize: 12,
                                //   fontWeight: FontWeight.w400,
                                // ),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                size: 0.015 * screenWidth,
                                color: AppColors.white,
                              ),
                            ),
                            const Divider(
                              color: AppColors.white,
                              height: 0,
                            ),
                            ListTile(
                              visualDensity: const VisualDensity(
                                horizontal: 0,
                                vertical: -4,
                              ),
                              title: Text(
                                'Kitchen',
                                style: TextConstants.subheadingTextStyle1
                                    .copyWith(
                                        color: AppColors.white,
                                        fontSize: 0.015 * screenWidth),
                                // style: TextStyle(
                                //   color: AppColors.white,
                                //   fontSize: 12,
                                //   fontWeight: FontWeight.w400,
                                // ),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                size: 0.015 * screenWidth,
                                color: AppColors.white,
                              ),
                            ),
                            const Divider(
                              color: AppColors.white,
                              height: 0,
                            ),
                            ListTile(
                              visualDensity: const VisualDensity(
                                horizontal: 0,
                                vertical: -4,
                              ),
                              title: Text(
                                'Bathroom 1',
                                style: TextConstants.subheadingTextStyle1
                                    .copyWith(
                                        color: AppColors.white,
                                        fontSize: 0.015 * screenWidth),
                                // style: TextStyle(
                                //   color: AppColors.white,
                                //   fontSize: 12,
                                //   fontWeight: FontWeight.w400,
                                // ),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                size: 0.015 * screenWidth,
                                color: AppColors.white,
                              ),
                            ),
                            const Divider(
                              color: AppColors.white,
                              height: 0,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 0.09 * screenHeight,
        width: 0.045 * screenWidth,
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AddNew(),
              ),
            );
          },
          backgroundColor: AppColors.primary,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          child: const Icon(
            Icons.add,
          ), // Set the desired color
        ),
      ),
    );
  }
}
