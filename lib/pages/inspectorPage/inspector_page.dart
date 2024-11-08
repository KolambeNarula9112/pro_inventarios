import 'package:deepcopy/deepcopy.dart';
import 'package:fabioo/clean_architecture/core/theme/blue_white.dart';
import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/pages/inspectorPage/inProgress/in_progress.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/widgets/common_drawer.dart';
import 'package:fabioo/widgets/drawer/drawer.dart';
import 'package:fabioo/widgets/text_style.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:localstorage/localstorage.dart';
import 'package:fabioo/routes.dart';
import '../../clean_architecture/core/utils/full_screen_keyboard.dart';
import '../../main.dart';
import '../../model/inspectionModel/inspections_model.dart';
import 'inspection_controller.dart';

class Inspector extends StatefulWidget {
  const Inspector({super.key});

  @override
  State<Inspector> createState() => _InspectorState();
}

class _InspectorState extends State<Inspector>
    with SingleTickerProviderStateMixin {
  final InspectorController controller = Get.put(InspectorController());
  final LocalStorage storage = LocalStorage('my_data');
  TextEditingController templateNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (controller.getInspections() == null) {
      controller.fetchInspections().then((val) {
        controller.inspections = controller.getInspections() ?? [];
        controller.filteredItems = controller.getInspections() ?? [];
      });
    }

    controller.templates = controller.fetchTemplate();
    controller.templateFilteredItems = controller.fetchTemplate();
    Debug.info("inspection_page_init");
    _tabController = TabController(length: 3, vsync: this);
  }

  late TabController _tabController;

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed
    _tabController.dispose();
    templateNameController.dispose();
    //controller.dispose();
    super.dispose();
  }

  AlertDialog createTemplateDialog() {
    return AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(5))),
        content: SingleChildScrollView(
          child: SizedBox(
              width: 489,
              height: 187,
              child: Column(children: [
                const Row(
                  children: [Text("Template", style: black17w600)],
                ),
                const SizedBox(
                  height: 20,
                ),
                TextField(
                  showCursor: true,
                  readOnly: true,
                  onTap: () {
                    fullScreenKeyboard(context, templateNameController.text,
                        (text) {
                      templateNameController.text = text;
                    });
                  },
                  controller: templateNameController,
                  cursorColor: Colors.black,
                  decoration: InputDecoration(
                    labelText: 'Name',
                    labelStyle: black14w500,
                    hintText: 'Enter template Name',
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                    enabledBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.grey.withOpacity(.5))),
                    focusedBorder: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: Colors.grey.withOpacity(.5))),
                  ),
                  maxLines: 1,
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                        onTap: () => Get.back(),
                        child: const Text("Cancel", style: black14w500)),
                    const SizedBox(width: 50),
                    InkWell(
                        onTap: () {
                          if (templateNameController.text.isNotEmpty) {
                            controller.createTemplate(
                                templateNameController.text, DateTime.now());
                            templateNameController.text = "";
                            controller.setTabIndex(2);
                            _tabController.index = 2;
                            Get.back();
                          }
                        },
                        child: Text("Save", style: purple14w500))
                  ],
                )
              ])),
        ));
  }

  AlertDialog chooseOptionDialog(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(5))),
      content: SizedBox(
        width: 354,
        height: 149,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                    onTap: () => Get.back(),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(size: 15, Icons.close),
                    ))
              ],
            ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Choose Option",
                  style: black17w600,
                )
              ],
            ),
            Expanded(
                child: Center(
                    child: SizedBox(
              width: 210 * 1.3,
              height: 70 * 1.3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                      onTap: () {
                        controller.createInspection().then((value) {
                          Get.back();
                          // Get.dialog(const AlertDialog(
                          //     title: Text(
                          //   "Inspection created successfully",
                          //   style: TextStyle(fontSize: 10),
                          // )));
                          Get.offNamed(RoutesClass.inspectorpage,preventDuplicates: false);
                        });
                      },
                      child: Image.asset(
                          width: 70 * 1.3, "assets/inspection_button.png")),
                  InkWell(
                      onTap: () {
                        Get.back();
                        Get.dialog(createTemplateDialog());
                      },
                      child: Image.asset(
                          width: 70 * 1.3, "assets/template_button.png"))
                ],
              ),
            )))
          ],
        ),
      ),
    );
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      //drawer: MyDrawer(),
      drawer: const CommonDrawer(),
      key: _scaffoldKey,
      appBar: AppBar(
        forceMaterialTransparency: true,
        leading: InkWell(
          onTap: () => _scaffoldKey.currentState!.openDrawer(),
          child: const Padding(
            padding: EdgeInsets.all(13.0),
            child: Image(
              image: AssetImage('assets/menu_icon.png'),
            ),
          ),
        ),
        title: Padding(
          padding: EdgeInsets.only(right: 0.068 * screenWidth),
          child: SizedBox(
            //width: screenWidth * 0.825,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Inspections".trr,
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
                //SizedBox(width: 0.02 * screenWidth),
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
                      //controller: searchController,
                      onChanged: (value) => (controller.searchQuery = value),
                      //onChanged: (value) => controller.filterSearchResults(value),
                      decoration: InputDecoration(
                        hintStyle: TextStyle(fontSize: 15),
                        hintText: "Search.....".trr,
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
                          vertical:
                              MediaQuery.of(context).size.shortestSide < 600
                                  ? 0.011 * screenWidth
                                  : 0.03 * screenWidth,
                        ),
                      ),
                      style: TextConstants.headingTextStyle1.copyWith(
                        color: AppColors.searchfield.withOpacity(0.5),
                        fontSize: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.017 * screenWidth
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
                //SizedBox(width: 0.025 * screenWidth),
                GestureDetector(
                  onTap: () {
                    //controller.fetchInspections();
                  },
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
                      color: Bw.lightBlue,
                    ),
                    child: InkWell(
                        onTap: () {
                          Get.dialog(chooseOptionDialog(context));
                        },
                        child: Text(
                          "Create New".trr,
                          style: TextConstants.headingTextStyle4.copyWith(
                              fontSize:
                                  MediaQuery.of(context).size.shortestSide < 600
                                      ? 0.015 * screenWidth
                                      : 0.05 * screenWidth,
                              color: Bw.pureWhite),
                        )),
                  ),
                ),
                //Notifications
                //SizedBox(width: 0.025 * screenWidth),

                // GestureDetector(
                //   onTap: () {},
                //   child: Container(
                //     width: MediaQuery.of(context).size.shortestSide < 600
                //         ? 0.04 * screenWidth
                //         : 0.05 * screenWidth,
                //     height: MediaQuery.of(context).size.shortestSide < 600
                //         ? 0.08 * screenHeight
                //         : 0.05 * screenHeight,
                //     decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(5),
                //       color: AppColors.primary.withOpacity(
                //         0.2,
                //       ),
                //     ),
                //     // child: GestureDetector(
                //     //   onTap: () {
                //     //     Get.toNamed(RoutesClass.notification);
                //     //   },
                //     //   child: Image.asset(
                //     //     'assets/notifications.png',
                //     //     color: AppColors.primary,
                //     //   ),
                //     // ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 0.088 * screenWidth,
          right: 0.088 * screenWidth,
        ),
        child: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  //left: 0.01 * screenWidth,
                  top: 0.02 * screenWidth,
                  bottom: 0.01 * screenWidth,
                ),
                child: Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.83 * screenWidth
                      : 0.05 * screenWidth,
                  height: (MediaQuery.of(context).size.shortestSide < 600)
                      ? 0.06 * screenWidth
                      : 0.3 * screenWidth,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Bw.skyBlue2,
                    border: Border.all(color: Bw.lightBlue),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicatorPadding: const EdgeInsets.only(
                        top: 5, bottom: 5, left: 15, right: 15),
                    indicator: BoxDecoration(
                      color: Bw.deepBlue,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    onTap: (i) {
                      controller.setTabIndex(i);
                    },
                    labelStyle: const TextStyle(color: Colors.white),
                    indicatorSize: TabBarIndicatorSize.tab,
                    tabs: [
                      Tab(
                        text: "In Progress".trr,
                      ),
                      Tab(
                        text: "Finalized".trr,
                      ),
                      Tab(
                        text: "Templates".trr,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.83 * screenWidth
                        : 0.05 * screenWidth,
                    //height: screenWidth *,
                    child: const InProgress()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
