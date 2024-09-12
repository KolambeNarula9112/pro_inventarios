import 'package:fabioo/clean_architecture/core/utils/debugger.dart';
import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import '../../../model/dependenciesModel/dependencies_types_model.dart';

class Summary extends StatefulWidget {
  const Summary({super.key});

  @override
  State<Summary> createState() => _SummaryState();
}

class _SummaryState extends State<Summary> {
  TextEditingController bedRoomController = TextEditingController();
  TextEditingController livingRoomController = TextEditingController();
  TextEditingController bathRoomController = TextEditingController();
  TextEditingController suiteController = TextEditingController();
  TextEditingController terraceController = TextEditingController();
  TextEditingController verandaController = TextEditingController();

  Map summaryDetails = {};
  SummaryTab sm = SummaryTab();
  bool found = false;
  List<DependenciesItems> dep = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    dep = DependenciesTypes()
        .items
        .where((e) =>
            e.primaryName?.toLowerCase() == "dependencies" &&
            e.inspectionId == Constants.currentInspectionId &&
            e.count != 0)
        .toList();
    Debug("_summary", dep);
    // debugPrint('summary: ${Constants.inspection.summaryTab}');
    // debugPrint(
    //     'changeData: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
    // if (Constants.inspection.summaryTab != null) {
    //   bedRoomController.text = Constants.inspection.summaryTab!.bedroom ?? '';
    //   livingRoomController.text =
    //       Constants.inspection.summaryTab!.livingroom ?? '';
    //   bathRoomController.text = Constants.inspection.summaryTab!.bathroom ?? '';
    //   suiteController.text = Constants.inspection.summaryTab!.suite ?? '';
    //   terraceController.text = Constants.inspection.summaryTab!.terrace ?? '';
    //   verandaController.text = Constants.inspection.summaryTab!.veranda ?? '';
    //   sm = Constants.inspection.summaryTab!;
    // } else {
    //   bathRoomController = TextEditingController();
    // }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: dep.isEmpty
            ? SizedBox(
                height: screenHeight * 0.50,
                child: Center(
                  child: Text(
                    'No Data Available'.trr,
                    style: TextConstants.headingTextStyle1.copyWith(
                        fontSize: 34,
                        color: const Color.fromRGBO(35, 35, 35, 0.2)),
                  ),
                ),
              )
            : Row(
                children: [
                  Expanded(
                    flex: 11,
                    child: Column(
                      children: [
                        ...(dep
                            .sublist(0, (dep.length / 2).round())
                            .map((e) => SizedBox(
                                  height: 60,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 5,
                                          left: 10,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Text(
                                                e.cardName ?? '',
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 50,
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: TextFormField(
                                                initialValue:
                                                    e.count.toString(),
                                                textDirection:
                                                    ui.TextDirection.rtl,
                                                readOnly: true,
                                                decoration: InputDecoration(
                                                  hintText: "".trr,
                                                  hintTextDirection:
                                                      ui.TextDirection.rtl,
                                                  hintStyle: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                  border: InputBorder.none,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Divider(
                                        color: Colors.black,
                                        thickness: 1.0,
                                        height: 1,
                                      ),
                                    ],
                                  ),
                                ))
                            .toList()),

                        // SizedBox(
                        //   height: 60,
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Padding(
                        //         padding: const EdgeInsets.only(
                        //           top: 5,
                        //           left: 10,
                        //         ),
                        //         child: Row(
                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //           children: [
                        //             Expanded(
                        //               flex: 1,
                        //               child: Text(
                        //                 "Bathroom".trr,
                        //                 style: const TextStyle(
                        //                     fontWeight: FontWeight.w600,
                        //                     fontSize: 14),
                        //               ),
                        //             ),
                        //             const SizedBox(
                        //               width: 50,
                        //             ),
                        //             Expanded(
                        //               flex: 2,
                        //               child: TextFormField(
                        //                 textDirection: ui.TextDirection.rtl,
                        //                 controller: bathRoomController,
                        //                 onChanged: (s) {
                        //                   sm.bathroom = s;
                        //                   Constants.inspection.summaryTab = sm;
                        //                   Constants.myLocalDB.put(
                        //                       Constants.currentInspectionId,
                        //                       (Constants.inspection.toJson()));
                        //                 },
                        //                 decoration: InputDecoration(
                        //                   hintText: "bathroom".trr,
                        //                   hintTextDirection: ui.TextDirection.rtl,
                        //                   hintStyle: const TextStyle(
                        //                     fontSize: 12,
                        //                     fontWeight: FontWeight.w400,
                        //                   ),
                        //                   border: InputBorder.none,
                        //                 ),
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //       const Divider(
                        //         color: Colors.black,
                        //         thickness: 1.0,
                        //         height: 1,
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // SizedBox(
                        //   height: 60,
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Padding(
                        //         padding: const EdgeInsets.only(
                        //           top: 5,
                        //           left: 10,
                        //         ),
                        //         child: Row(
                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //           children: [
                        //             Expanded(
                        //               flex: 1,
                        //               child: Text(
                        //                 "Terrace".trr,
                        //                 style: const TextStyle(
                        //                     fontWeight: FontWeight.w600,
                        //                     fontSize: 14),
                        //               ),
                        //             ),
                        //             const SizedBox(
                        //               width: 50,
                        //             ),
                        //             Expanded(
                        //               flex: 2,
                        //               child: TextFormField(
                        //                 textDirection: ui.TextDirection.rtl,
                        //                 controller: terraceController,
                        //                 onChanged: (s) {
                        //                   sm.terrace = s;
                        //                   Constants.inspection.summaryTab = sm;
                        //                   Constants.myLocalDB.put(
                        //                       Constants.currentInspectionId,
                        //                       (Constants.inspection.toJson()));
                        //                 },
                        //                 decoration: InputDecoration(
                        //                   hintText: "terrace".trr,
                        //                   hintTextDirection: ui.TextDirection.rtl,
                        //                   hintStyle: const TextStyle(
                        //                     fontSize: 12,
                        //                     fontWeight: FontWeight.w400,
                        //                   ),
                        //                   border: InputBorder.none,
                        //                 ),
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //       const Divider(
                        //         color: Colors.black,
                        //         thickness: 1.0,
                        //         height: 1,
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Align(
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          ...(dep
                              .sublist(0, ((dep.length / 2).floor() - 1).abs())
                              .map((e) => Column(
                                    children: [
                                      const Divider(
                                        color: Colors.transparent,
                                        height: 9,
                                      ),
                                      Container(
                                        width: 1,
                                        height: 35,
                                        color: AppColors.divider,
                                      ),
                                      const Divider(
                                          color: Colors.transparent, height: 3),
                                      Container(
                                        width: 13,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color:
                                              AppColors.text.withOpacity(0.1),
                                        ),
                                      ),
                                    ],
                                  ))
                              .toList()),

                          // const Divider(
                          //   color: Colors.transparent,
                          //   height: 6,
                          // ),
                          // Container(
                          //   width: 1,
                          //   height: 35,
                          //   color: AppColors.divider,
                          // ),
                          // const Divider(color: Colors.transparent, height: 2),
                          // Container(
                          //   width: 13,
                          //   height: 20,
                          //   decoration: BoxDecoration(
                          //     shape: BoxShape.circle,
                          //     color: AppColors.text.withOpacity(0.1),
                          //   ),
                          // ),
                          // const Divider(
                          //   color: Colors.transparent,
                          //   height: 3,
                          // ),
                          // Container(
                          //   width: 1,
                          //   height: 35,
                          //   color: AppColors.divider,
                          // ),
                          // const Divider(color: Colors.transparent, height: 2),
                          // Container(
                          //   width: 13,
                          //   height: 20,
                          //   decoration: BoxDecoration(
                          //     shape: BoxShape.circle,
                          //     color: AppColors.text.withOpacity(0.1),
                          //   ),
                          // ),
                          // const Divider(
                          //   color: Colors.transparent,
                          //   height: 3,
                          // ),
                          // Container(
                          //   width: 1,
                          //   height: 35,
                          //   color: AppColors.divider,
                          // ),
                          // const Divider(color: Colors.transparent, height: 2),
                          // Container(
                          //   width: 13,
                          //   height: 20,
                          //   decoration: BoxDecoration(
                          //     shape: BoxShape.circle,
                          //     color: AppColors.text.withOpacity(0.1),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 11,
                    child: Column(
                      children: [
                        ...(dep
                            .sublist((dep.length / 2).round(), dep.length)
                            .map((e) => SizedBox(
                                  height: 60,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 5,
                                          left: 10,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Text(
                                                e.cardName ?? '',
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 50,
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: TextFormField(
                                                initialValue:
                                                    e.count.toString(),
                                                textDirection:
                                                    ui.TextDirection.rtl,
                                                readOnly: true,
                                                decoration: InputDecoration(
                                                  hintText: "".trr,
                                                  hintTextDirection:
                                                      ui.TextDirection.rtl,
                                                  hintStyle: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                  border: InputBorder.none,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Divider(
                                        color: Colors.black,
                                        thickness: 1.0,
                                        height: 1,
                                      ),
                                    ],
                                  ),
                                ))
                            .toList()),
                        if (dep.length % 2 != 0)
                          SizedBox(
                            height: 60,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 5,
                                    left: 10,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Expanded(
                                        flex: 1,
                                        child: Text(
                                          '',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 50,
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: TextFormField(
                                          initialValue: "",
                                          textDirection: ui.TextDirection.rtl,
                                          readOnly: true,
                                          decoration: InputDecoration(
                                            hintText: "".trr,
                                            hintTextDirection:
                                                ui.TextDirection.rtl,
                                            hintStyle: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            border: InputBorder.none,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Divider(
                                  color: Colors.black,
                                  thickness: 1.0,
                                  height: 1,
                                ),
                              ],
                            ),
                          )
                        // SizedBox(
                        //   height: 60,
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Padding(
                        //         padding: const EdgeInsets.only(
                        //           top: 5,
                        //           left: 10,
                        //         ),
                        //         child: Row(
                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //           children: [
                        //             Expanded(
                        //               flex: 1,
                        //               child: Text(
                        //                 "Living Room".trr,
                        //                 style: const TextStyle(
                        //                     fontWeight: FontWeight.w600,
                        //                     fontSize: 14),
                        //               ),
                        //             ),
                        //             const SizedBox(
                        //               width: 50,
                        //             ),
                        //             Expanded(
                        //               flex: 2,
                        //               child: TextFormField(
                        //                 textDirection: ui.TextDirection.rtl,
                        //                 controller: livingRoomController,
                        //                 onChanged: (s) {
                        //                   sm.livingroom = s;
                        //                   //if(Con)
                        //                   Constants.inspection.summaryTab = sm;
                        //                   Constants.myLocalDB.put(
                        //                       Constants.currentInspectionId,
                        //                       (Constants.inspection.toJson()));
                        //                   debugPrint(
                        //                       '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                        //                   debugPrint(
                        //                       '@2: ${Constants.inspection.summaryTab?.bedroom}');
                        //                   debugPrint('@3: ${sm.bedroom}');
                        //                 },
                        //                 decoration: InputDecoration(
                        //                   hintText: "living room".trr,
                        //                   hintTextDirection: ui.TextDirection.rtl,
                        //                   hintStyle: const TextStyle(
                        //                     fontSize: 12,
                        //                     fontWeight: FontWeight.w400,
                        //                   ),
                        //                   border: InputBorder.none,
                        //                 ),
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //       const Divider(
                        //         color: Colors.black,
                        //         thickness: 1.0,
                        //         height: 1,
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // SizedBox(
                        //   height: 60,
                        //   //color: Colors.green,
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Padding(
                        //         padding: const EdgeInsets.only(
                        //           top: 5,
                        //           left: 10,
                        //         ),
                        //         child: Row(
                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //           children: [
                        //             Expanded(
                        //               flex: 1,
                        //               child: Text(
                        //                 "Suite".trr,
                        //                 style: const TextStyle(
                        //                     fontWeight: FontWeight.w600,
                        //                     fontSize: 14),
                        //               ),
                        //             ),
                        //             const SizedBox(
                        //               width: 50,
                        //             ),
                        //             Expanded(
                        //               flex: 2,
                        //               child: TextFormField(
                        //                 textDirection: ui.TextDirection.rtl,
                        //                 controller: suiteController,
                        //                 onChanged: (s) {
                        //                   sm.suite = s;
                        //                   Constants.inspection.summaryTab = sm;
                        //                   Constants.myLocalDB.put(
                        //                       Constants.currentInspectionId,
                        //                       (Constants.inspection.toJson()));
                        //                   debugPrint(
                        //                       '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                        //                   debugPrint(
                        //                       '@2: ${Constants.inspection.summaryTab?.suite}');
                        //                   debugPrint('@3: ${sm.bedroom}');
                        //                 },
                        //                 decoration: InputDecoration(
                        //                   hintText: "suite".trr,
                        //                   hintTextDirection: ui.TextDirection.rtl,
                        //                   hintStyle: const TextStyle(
                        //                     fontSize: 12,
                        //                     fontWeight: FontWeight.w400,
                        //                   ),
                        //                   border: InputBorder.none,
                        //                 ),
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //       const Divider(
                        //         color: Colors.black,
                        //         thickness: 1.0,
                        //         height: 1,
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // SizedBox(
                        //   height: 60,
                        //   child: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Padding(
                        //         padding: const EdgeInsets.only(
                        //           top: 5,
                        //           left: 10,
                        //         ),
                        //         child: Row(
                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //           children: [
                        //             Expanded(
                        //               flex: 1,
                        //               child: Text(
                        //                 "Veranda".trr,
                        //                 style: const TextStyle(
                        //                     fontWeight: FontWeight.w600,
                        //                     fontSize: 14),
                        //               ),
                        //             ),
                        //             const SizedBox(
                        //               width: 50,
                        //             ),
                        //             Expanded(
                        //               flex: 2,
                        //               child: TextFormField(
                        //                 textDirection: ui.TextDirection.rtl,
                        //                 controller: verandaController,
                        //                 onChanged: (s) {
                        //                   sm.veranda = s;
                        //                   Constants.inspection.summaryTab = sm;
                        //                   Constants.myLocalDB.put(
                        //                       Constants.currentInspectionId,
                        //                       (Constants.inspection.toJson()));
                        //                   // debugPrint('@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                        //                   // debugPrint('@2: ${Constants.inspection.summaryTab?.bedroom}');
                        //                   // debugPrint('@3: ${sm.bedroom}');
                        //                 },
                        //                 decoration: InputDecoration(
                        //                   hintText: "veranda".trr,
                        //                   hintTextDirection: ui.TextDirection.rtl,
                        //                   hintStyle: const TextStyle(
                        //                     fontSize: 12,
                        //                     fontWeight: FontWeight.w400,
                        //                   ),
                        //                   border: InputBorder.none,
                        //                 ),
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //       const Divider(
                        //         color: Colors.black,
                        //         thickness: 1.0,
                        //         height: 1,
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
