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
                      child: const TabBar(
                        indicatorSize: TabBarIndicatorSize.tab,
                        tabs: [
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
              // Expanded(
              //   child: ListView.builder(
              //     shrinkWrap: true,
              //     itemCount: 5,
              //     itemBuilder: (context, index) {
              //       bool isEvenIndex = index % 2 == 0;
              //       return Padding(
              //         padding: EdgeInsets.only(
              //           left: 0.095 * screenWidth,
              //           top: 0.01 * screenWidth,
              //           right: 0.075 * screenWidth,
              //           bottom: 0.01 * screenWidth,
              //         ),
              //         child: Container(
              //           width: MediaQuery.of(context).size.shortestSide < 600
              //               ? 0.83 * screenWidth
              //               : 0.05 * screenWidth,
              //           height: (MediaQuery.of(context).size.shortestSide < 600)
              //               ? 0.12 * screenWidth
              //               : 0.2 * screenWidth,
              //           decoration: BoxDecoration(
              //             borderRadius: BorderRadius.circular(5),
              //             border: Border.all(
              //               color: AppColors.searchfield,
              //             ),
              //             color: AppColors.container,
              //           ),
              //           child: Column(
              //             children: [
              //               Row(
              //                 children: [
              //                   Column(
              //                     children: [
              //                       Padding(
              //                         padding: EdgeInsets.only(
              //                           left: 0.025 * screenWidth,
              //                           top: 0.01 * screenWidth,
              //                         ),
              //                         child: Image.asset(
              //                           'assets/blueindex.png',
              //                         ),
              //                       ),
              //                     ],
              //                   ),
              //                   Column(
              //                     children: [
              //                       Row(
              //                         children: [
              //                           Column(
              //                             children: [
              //                               Padding(
              //                                 padding: EdgeInsets.only(
              //                                   left: 0.01 * screenWidth,
              //                                   top: 0.01 * screenWidth,
              //                                 ),
              //                                 child: Text(
              //                                   "INV 001 - POP001 - Mahipal Khandari Haridwar",
              //                                   style: TextStyle(
              //                                     fontSize: MediaQuery.of(
              //                                                     context)
              //                                                 .size
              //                                                 .shortestSide <
              //                                             600
              //                                         ? 0.015 * screenWidth
              //                                         : 0.05 * screenWidth,
              //                                     fontWeight: FontWeight.w700,
              //                                   ),
              //                                 ),
              //                               ),
              //                             ],
              //                           ),
              //                           Padding(
              //                             padding: EdgeInsets.only(
              //                               left: 0.419 * screenWidth,
              //                               top: 0.005 * screenWidth,
              //                             ),
              //                             child: Builder(
              //                               builder: (context) =>
              //                                   GestureDetector(
              //                                 onTap: () {
              //                                   showMenu(
              //                                     context: context,
              //                                     position: const RelativeRect
              //                                         .fromLTRB(1, 0, 0, 1),
              //                                     items: [
              //                                       const PopupMenuItem<String>(
              //                                         value: 'copy',
              //                                         child: ListTile(
              //                                           leading:
              //                                               Icon(Icons.copy),
              //                                           title: Text('Copy'),
              //                                         ),
              //                                       ),
              //                                       const PopupMenuItem<String>(
              //                                         value: 'copyAll',
              //                                         child: ListTile(
              //                                           leading:
              //                                               Icon(Icons.copy),
              //                                           title: Text('Copy All'),
              //                                         ),
              //                                       ),
              //                                       const PopupMenuItem<String>(
              //                                         value: 'createTemplate',
              //                                         child: ListTile(
              //                                           leading:
              //                                               Icon(Icons.copy),
              //                                           title: Text(
              //                                               'Create Template'),
              //                                         ),
              //                                       ),
              //                                       const PopupMenuItem<String>(
              //                                         value: 'assignTemplate',
              //                                         child: ListTile(
              //                                           leading:
              //                                               Icon(Icons.copy),
              //                                           title: Text(
              //                                               'Assign Template'),
              //                                         ),
              //                                       ),
              //                                       const PopupMenuItem<String>(
              //                                         value: 'seeReport',
              //                                         child: ListTile(
              //                                           leading:
              //                                               Icon(Icons.copy),
              //                                           title: Text(
              //                                               'See Report in PDF'),
              //                                         ),
              //                                       ),
              //                                       const PopupMenuItem<String>(
              //                                         value: 'send',
              //                                         child: ListTile(
              //                                           leading:
              //                                               Icon(Icons.copy),
              //                                           title: Text('Send'),
              //                                         ),
              //                                       ),
              //                                       const PopupMenuItem<String>(
              //                                         value: 'delete',
              //                                         child: ListTile(
              //                                           leading:
              //                                               Icon(Icons.delete),
              //                                           title: Text('Delete'),
              //                                         ),
              //                                       ),
              //                                     ],
              //                                   );
              //                                 },
              //                                 child: const Icon(
              //                                   Icons.more_vert,
              //                                   size: 20,
              //                                 ),
              //                               ),
              //                             ),
              //                           ),
              //                         ],
              //                       ),
              //                     ],
              //                   ),
              //                 ],
              //               ),
              //               Row(
              //                 children: [
              //                   Column(
              //                     children: [
              //                       Padding(
              //                         padding: EdgeInsets.only(
              //                           left: 0.025 * screenWidth,
              //                           top: 0.01 * screenWidth,
              //                         ),
              //                         child: Image.asset(
              //                           'assets/calendartick.png',
              //                           width: 17,
              //                           height: 17,
              //                         ),
              //                       ),
              //                     ],
              //                   ),
              //                   Column(
              //                     children: [
              //                       Padding(
              //                         padding: EdgeInsets.only(
              //                           left: 0.01 * screenWidth,
              //                           top: 0.01 * screenWidth,
              //                         ),
              //                         child: Text(
              //                           "10, Oct, 2023",
              //                           style: TextStyle(
              //                             fontSize: MediaQuery.of(context)
              //                                         .size
              //                                         .shortestSide <
              //                                     600
              //                                 ? 0.015 * screenWidth
              //                                 : 0.05 * screenWidth,
              //                             fontWeight: FontWeight.w400,
              //                           ),
              //                         ),
              //                       ),
              //                     ],
              //                   ),
              //                 ],
              //               ),
              //               Row(
              //                 children: [
              //                   Column(
              //                     children: [
              //                       Padding(
              //                         padding: EdgeInsets.only(
              //                           left: 0.025 * screenWidth,
              //                           top: 0.001 * screenWidth,
              //                         ),
              //                         child: Image.asset(
              //                           'assets/location.png',
              //                           width: 17,
              //                           height: 17,
              //                         ),
              //                       ),
              //                     ],
              //                   ),
              //                   Column(
              //                     children: [
              //                       Padding(
              //                         padding: EdgeInsets.only(
              //                           left: 0.01 * screenWidth,
              //                           top: 0.01 * screenWidth,
              //                         ),
              //                         child: Row(
              //                           children: [
              //                             RichText(
              //                               text: TextSpan(
              //                                 children: [
              //                                   TextSpan(
              //                                     text:
              //                                         "Mahipal Khandari, near Haridwar, India\n",
              //                                     style: TextStyle(
              //                                       fontSize: MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600
              //                                           ? 0.015 * screenWidth
              //                                           : 0.05 * screenWidth,
              //                                       fontWeight: FontWeight.w400,
              //                                       color: AppColors.text,
              //                                     ),
              //                                   ),
              //                                   TextSpan(
              //                                     text: "Uttar Pradesh, India",
              //                                     style: TextStyle(
              //                                       fontSize: MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600
              //                                           ? 0.015 * screenWidth
              //                                           : 0.05 * screenWidth,
              //                                       fontWeight: FontWeight.w400,
              //                                       color: AppColors.text,
              //                                     ),
              //                                   ),
              //                                   WidgetSpan(
              //                                     child: Container(width: 10),
              //                                   ),
              //                                   TextSpan(
              //                                     text: "View to Map",
              //                                     style: TextStyle(
              //                                       fontSize: MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600
              //                                           ? 0.01 * screenWidth
              //                                           : 0.05 * screenWidth,
              //                                       fontWeight: FontWeight.w600,
              //                                       color: AppColors.primary,
              //                                     ),
              //                                   ),
              //                                 ],
              //                               ),
              //                             ),
              //                             // Adjustments for item counts 2 and 4
              //                             if (isEvenIndex)
              //                               Padding(
              //                                 padding: EdgeInsets.only(
              //                                   left: 0.19 * screenWidth,
              //                                   right: 0.02 * screenWidth,
              //                                 ),
              //                                 child: Row(
              //                                   children: [
              //                                     const SizedBox(width: 10),
              //                                     Container(
              //                                       width: MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600
              //                                           ? 0.1 * screenWidth
              //                                           : 0.05 * screenWidth,
              //                                       height: (MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600)
              //                                           ? 0.03 * screenWidth
              //                                           : 0.2 * screenWidth,
              //                                       // width: 91,
              //                                       // height: 24,
              //                                       decoration: BoxDecoration(
              //                                         borderRadius:
              //                                             BorderRadius.circular(
              //                                                 5),
              //                                         color: AppColors.primary
              //                                             .withOpacity(0.1),
              //                                       ),
              //                                       child: Center(
              //                                         child: Text(
              //                                           "View Summary",
              //                                           style: TextStyle(
              //                                             // fontSize: 10,
              //                                             fontSize: MediaQuery.of(
              //                                                             context)
              //                                                         .size
              //                                                         .shortestSide <
              //                                                     600
              //                                                 ? 0.012 *
              //                                                     screenWidth
              //                                                 : 0.05 *
              //                                                     screenWidth,
              //                                             fontWeight:
              //                                                 FontWeight.w400,
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ),
              //                                     const SizedBox(width: 10),
              //                                     Container(
              //                                       width: MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600
              //                                           ? 0.08 * screenWidth
              //                                           : 0.05 * screenWidth,
              //                                       height: (MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600)
              //                                           ? 0.03 * screenWidth
              //                                           : 0.2 * screenWidth,
              //                                       // width: 70,
              //                                       // height: 24,
              //                                       decoration: BoxDecoration(
              //                                         borderRadius:
              //                                             BorderRadius.circular(
              //                                                 5),
              //                                         color: AppColors.reject
              //                                             .withOpacity(0.1),
              //                                       ),
              //                                       child: Row(
              //                                         mainAxisAlignment:
              //                                             MainAxisAlignment
              //                                                 .center,
              //                                         children: [
              //                                           Center(
              //                                             child: Image.asset(
              //                                               'assets/reject.png',
              //                                             ),
              //                                           ),
              //                                           const SizedBox(
              //                                               width: 5),
              //                                           Text(
              //                                             "Reject",
              //                                             style: TextStyle(
              //                                               fontSize: MediaQuery.of(
              //                                                               context)
              //                                                           .size
              //                                                           .shortestSide <
              //                                                       600
              //                                                   ? 0.012 *
              //                                                       screenWidth
              //                                                   : 0.05 *
              //                                                       screenWidth,
              //                                               fontWeight:
              //                                                   FontWeight.w400,
              //                                               color: AppColors
              //                                                   .reject,
              //                                             ),
              //                                           ),
              //                                         ],
              //                                       ),
              //                                     ),
              //                                     const SizedBox(width: 10),
              //                                     Container(
              //                                       width: MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600
              //                                           ? 0.08 * screenWidth
              //                                           : 0.05 * screenWidth,
              //                                       height: (MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600)
              //                                           ? 0.03 * screenWidth
              //                                           : 0.2 * screenWidth,
              //                                       decoration: BoxDecoration(
              //                                         borderRadius:
              //                                             BorderRadius.circular(
              //                                                 5),
              //                                         color: AppColors.accept
              //                                             .withOpacity(0.1),
              //                                       ),
              //                                       child: Row(
              //                                         mainAxisAlignment:
              //                                             MainAxisAlignment
              //                                                 .center,
              //                                         children: [
              //                                           Center(
              //                                             child: Image.asset(
              //                                               'assets/accept.png',
              //                                             ),
              //                                           ),
              //                                           const SizedBox(
              //                                               width: 5),
              //                                           Text(
              //                                             "Accept",
              //                                             style: TextStyle(
              //                                               fontSize: MediaQuery.of(
              //                                                               context)
              //                                                           .size
              //                                                           .shortestSide <
              //                                                       600
              //                                                   ? 0.012 *
              //                                                       screenWidth
              //                                                   : 0.05 *
              //                                                       screenWidth,
              //                                               fontWeight:
              //                                                   FontWeight.w400,
              //                                               color: AppColors
              //                                                   .accept,
              //                                             ),
              //                                           ),
              //                                         ],
              //                                       ),
              //                                     ),
              //                                   ],
              //                                 ),
              //                               ),

              //                             if (!isEvenIndex) // Widgets for odd indices
              //                               Padding(
              //                                 padding: EdgeInsets.only(
              //                                   left: 0.29 * screenWidth,
              //                                   right: 0.02 * screenWidth,
              //                                 ),
              //                                 child: Row(
              //                                   children: [
              //                                     const SizedBox(width: 10),
              //                                     Container(
              //                                       width: MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600
              //                                           ? 0.1 * screenWidth
              //                                           : 0.05 * screenWidth,
              //                                       height: (MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600)
              //                                           ? 0.03 * screenWidth
              //                                           : 0.2 * screenWidth,
              //                                       // width: 91,
              //                                       // height: 24,
              //                                       decoration: BoxDecoration(
              //                                         borderRadius:
              //                                             BorderRadius.circular(
              //                                                 5),
              //                                         color: AppColors.primary
              //                                             .withOpacity(0.1),
              //                                       ),
              //                                       child: Center(
              //                                         child: Text(
              //                                           "Finalize",
              //                                           style: TextStyle(
              //                                             // fontSize: 10,
              //                                             fontSize: MediaQuery.of(
              //                                                             context)
              //                                                         .size
              //                                                         .shortestSide <
              //                                                     600
              //                                                 ? 0.012 *
              //                                                     screenWidth
              //                                                 : 0.05 *
              //                                                     screenWidth,
              //                                             fontWeight:
              //                                                 FontWeight.w700,
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ),
              //                                     const SizedBox(width: 10),
              //                                     Container(
              //                                       // Widgets for odd indices
              //                                       width: MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600
              //                                           ? 0.07 * screenWidth
              //                                           : 0.05 * screenWidth,
              //                                       height: (MediaQuery.of(
              //                                                       context)
              //                                                   .size
              //                                                   .shortestSide <
              //                                               600)
              //                                           ? 0.03 * screenWidth
              //                                           : 0.2 * screenWidth,
              //                                       // width: 50,
              //                                       // height: 24,
              //                                       decoration: BoxDecoration(
              //                                         borderRadius:
              //                                             BorderRadius.circular(
              //                                                 5),
              //                                         color: AppColors.edit
              //                                             .withOpacity(0.2),
              //                                       ),
              //                                       child: Row(
              //                                         mainAxisAlignment:
              //                                             MainAxisAlignment
              //                                                 .center,
              //                                         children: [
              //                                           GestureDetector(
              //                                             onTap: () {
              //                                               Get.toNamed(
              //                                                   RoutesClass
              //                                                       .editscreen);
              //                                             },
              //                                             child: const Text(
              //                                               "Edit",
              //                                               style: TextStyle(
              //                                                 fontSize: 10,
              //                                                 fontWeight:
              //                                                     FontWeight
              //                                                         .w700,
              //                                                 color: AppColors
              //                                                     .text,
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ],
              //                                       ),
              //                                     ),
              //                                   ],
              //                                 ),
              //                               ),
              //                           ],
              //                         ),
              //                       ),
              //                     ],
              //                   ),
              //                 ],
              //               ),
              //             ],
              //           ),
              //         ),
              //       );
              //     },
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
