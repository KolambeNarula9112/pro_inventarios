import 'package:fabioo/clean_architecture/core/utils/typedef.dart';
import 'package:fabioo/model/inspectionModel/inspections_model.dart';
import 'package:fabioo/pages/tabPages/basic/updated_basic_information_data.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fabioo/component/camera/camera_module.dart';
import 'package:fabioo/theme/color.dart';

import '../../../clean_architecture/core/utils/debugger.dart';
import '../../../clean_architecture/core/utils/full_screen_keyboard.dart';

class Gas extends StatefulWidget {
  // Basicinformation? gasList;
  final String id;
  Gas({super.key, required this.id});

  @override
  State<Gas> createState() => _GasState();
}

class _GasState extends State<Gas> {
  // List<File?> selectedImages = List.filled(7, null);
  // int selectedImageIndex = 0;

  //final BasicInformationController basicInfo = Get.find<BasicInformationController>();
  TextEditingController reading1Controller = TextEditingController();
  TextEditingController reading2Controller = TextEditingController();
  TextEditingController descriptionsController = TextEditingController();

// store data hive
  Map basicInfooo = {};
  BasicInformation info = BasicInformation();
  bool found = false;
  bool notAbleToAccess = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    debugPrint(
        'changeData: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
    if (Constants.inspection.basicInformation != null) {
      for (BasicInformation ele
          in (Constants.inspection.basicInformation ?? [])) {
        // debugPrint('initialData: 11 ${jsonEncode(ele)}');
        if (ele.metertype == 'Gas') {
          reading1Controller.text = ele.reading1 ?? '';
          reading2Controller.text = ele.reading2 ?? '';
          descriptionsController.text = ele.description ?? '';
          notAbleToAccess = ele.noTableToAccess ?? false;
          info = ele;
          found = true;
          break;
        }
      }
    }
    if (!found) {
      info.metertype = 'Gas';
    }

    // basicInfooo.addAll({'metertype': 'Gas'});
    // debugPrint('123 ${Constants.myLocalDB.get('basicinformation')}');
    //
    // List items = Constants.myLocalDB.get('basicinformation');
    // bool found = false;
    // for(var item in items) {
    //   if(item['metertype'] == 'Gas') {
    //     int index = items.indexOf(item);
    //     reading1Controller = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[index]['reading1']);
    //     reading2Controller = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[index]['reading2']);
    //     descriptionsController = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[index]['description']);
    //     found = true;
    //     break;
    //   }
    // }
    // if(!found) {
    //   reading1Controller = TextEditingController();
    //   reading2Controller = TextEditingController();
    //   descriptionsController = TextEditingController();
    // }

    // if (basicInfo.updatedGas != null && basicInfo.updatedGas!.reading1 != null && basicInfo.updatedGas!.reading2 != null && basicInfo.updatedGas!.description != null ){
    //   reading1Controller.text = basicInfo.updatedGas!.reading1!;
    //   reading2Controller.text = basicInfo.updatedGas!.reading2!;
    //   descriptionsController.text = basicInfo.updatedGas!.description!;
    // }

    //   basicInfo.fatchToLocalStorage('${basicInfo.updatedGas?.sId}');
    //  basicInfo.upd();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    // basicInfo.saveToLocalStorage('${basicInfo.updatedGas?.sId}');
    reading1Controller.dispose();
    reading2Controller.dispose();
    descriptionsController.dispose();
    // basicInfo.upd();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 15,
                        ),
                        child: Text(
                          "Reading 1".trr,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 200,
                  ),
                  Column(
                    children: [
                      Text(
                        "ID of Equipment".trr,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                ],
              ),
              // const SizedBox(
              //   height: 5,
              // ),
              // Row(
              //   children: [
              //     Column(
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(
              //             left: 15,
              //           ),
              //           child: Container(
              //             width: 200,
              //             height: 30,
              //             decoration: BoxDecoration(
              //               borderRadius: BorderRadius.circular(
              //                 3,
              //               ),
              //               border: Border.all(
              //                 color: AppColors.divider,
              //               ),
              //             ),
              //             child: Padding(
              //               padding: const EdgeInsets.only(left: 5),
              //               child: TextFormField(
              //                 controller: reading1Controller,
              //                 onChanged: (s){
              //                   updatedGasData['reading1'] = s;
              //                 },
              //                 decoration: InputDecoration(
              //                   hintText: 'Write Reading',
              //                   hintStyle: TextStyle(
              //                     fontSize: 12,
              //                     fontWeight: FontWeight.w400,
              //                     color: AppColors.text.withOpacity(
              //                       0.3,
              //                     ),
              //                   ),
              //                   border: InputBorder.none,
              //                 ),
              //               ),
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //     const SizedBox(
              //       width: 40,
              //     ),
              //     Column(
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(
              //             left: 15,
              //           ),
              //           child: Container(
              //             width: 200,
              //             height: 30,
              //             decoration: BoxDecoration(
              //               borderRadius: BorderRadius.circular(
              //                 3,
              //               ),
              //               border: Border.all(
              //                 color: AppColors.divider,
              //               ),
              //             ),
              //             child: Padding(
              //               padding: const EdgeInsets.only(left: 5),
              //               child: TextFormField(
              //                 controller: reading2Controller,
              //                 onChanged: (s){
              //                   updatedGasData['reading2'] = s;
              //                 },
              //                 decoration: InputDecoration(
              //                   hintText: 'ID of Equipment ',
              //                   hintStyle: TextStyle(
              //                     fontSize: 12,
              //                     fontWeight: FontWeight.w400,
              //                     color: AppColors.text.withOpacity(
              //                       0.3,
              //                     ),
              //                   ),
              //                   border: InputBorder.none,
              //                 ),
              //               ),
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ],
              // ),
              // Row(
              //   children: [
              //     Column(
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(left: 15, top: 7),
              //           child: Container(
              //             width: 10,
              //             height: 10,
              //             decoration: BoxDecoration(
              //               shape: BoxShape.circle,
              //               border: Border.all(
              //                 color: AppColors.divider,
              //                 width: 1.5,
              //               ),
              //             ),
              //             child: const CircleAvatar(
              //               backgroundColor: AppColors.container,
              //               radius: 5,
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //     Column(
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(
              //             left: 5,
              //             top: 6,
              //           ),
              //           child: Text(
              //             "I was not able to access the equipment",
              //             style: TextStyle(
              //               fontSize: 9,
              //               fontWeight: FontWeight.w400,
              //               color: AppColors.text.withOpacity(
              //                 0.5,
              //               ),
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ],
              // ),
              // const SizedBox(
              //   height: 15,
              // ),
              // Row(
              //   children: [
              //     Column(
              //       children: [
              //         Padding(
              //           padding: const EdgeInsets.only(
              //             left: 15,
              //           ),
              //           child: Container(
              //             width: 455,
              //             height: 36,
              //             decoration: BoxDecoration(
              //               borderRadius: BorderRadius.circular(
              //                 3,
              //               ),
              //               border: Border.all(
              //                 color: AppColors.divider,
              //               ),
              //             ),
              //             child: Padding(
              //               padding: const EdgeInsets.only(
              //                 left: 5,
              //                 bottom: 3,
              //               ),
              //               child: TextFormField(
              //                 controller: descriptionsController,
              //                 onChanged: (s){
              //                   updatedGasData['description'] = s;
              //                 },
              //                 decoration: InputDecoration(
              //                   hintText: 'Observation',
              //                   hintStyle: TextStyle(
              //                     fontSize: 12,
              //                     fontWeight: FontWeight.w400,
              //                     color: AppColors.text.withOpacity(
              //                       0.3,
              //                     ),
              //                   ),
              //                   border: InputBorder.none,
              //                 ),
              //               ),
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ],
              // ),
              const SizedBox(
                height: 10,
              ),

              GetBuilder<BasicInformationController>(builder: (gc) {
                //reading1Controller.text = gc.updatedGas?.reading1??'';
                //reading2Controller.text = gc.updatedGas?.reading2??'';
                //descriptionsController.text = gc.updatedGas?.description??'';
                return Column(
                  children: [
                    Row(
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 15,
                              ),
                              child: Container(
                                width: 200,
                                height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    3,
                                  ),
                                  border: Border.all(
                                    color: AppColors.divider,
                                  ),
                                ),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(left: 5, bottom: 8),
                                  child: TextFormField(
                                    showCursor: true,
                                    readOnly: true,
                                    controller: reading1Controller,
                                    onTap: () {
                                      fullScreenKeyboard(
                                          context, reading1Controller.text,
                                          (text) {
                                        reading1Controller.text = text;
                                        info.reading1 = text;
                                        Constants.inspection.basicInformation ??
                                            [];
                                        bool found = false;
                                        for (BasicInformation item in Constants
                                                .inspection.basicInformation ??
                                            []) {
                                          if (item.metertype == 'Gas') {
                                            item.reading1 = text;
                                            found = true;
                                          }
                                        }
                                        if (!found) {
                                          Constants.inspection.basicInformation
                                              ?.add(info);
                                        }
                                        Constants.myLocalDB.put(
                                            Constants.currentInspectionId,
                                            (Constants.inspection.toJson()));
                                      });
                                    },

                                    // onChanged: (s){
                                    //   basicinformation.reading1 = s;
                                    //   basicInfooo.addAll({'reading1': reading1Controller.text});
                                    //
                                    //   List items = Constants.myLocalDB.get('basicinformation');
                                    //   bool found = false;
                                    //   for(var item in items) {
                                    //     if(item['metertype'] == 'Gas') {
                                    //       int index = items.indexOf(item);
                                    //       Constants.myLocalDB.get('basicinformation')[index]['reading1'] = s;
                                    //       found = true;
                                    //       break;
                                    //     }
                                    //   }
                                    //   if(!found) {
                                    //     Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                                    //   }
                                    //   debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                                    //   // if (basicInfo.updatedFascade == null){
                                    //   //   basicInfo.setUpdatedFascade(Basicinformation(
                                    //   //     metertype: 'Fascade',
                                    //   //     description: s,
                                    //   //   ));
                                    //   // }else {
                                    //   //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                                    //   // }
                                    // },

                                    decoration: InputDecoration(
                                      hintText: 'Write Reading'.trr,
                                      hintStyle: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.text.withOpacity(
                                          0.3,
                                        ),
                                      ),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 40,
                        ),
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 15,
                              ),
                              child: Container(
                                width: 200,
                                height: 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    3,
                                  ),
                                  border: Border.all(
                                    color: AppColors.divider,
                                  ),
                                ),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(left: 5, bottom: 8),
                                  child: TextFormField(
                                    showCursor: true,
                                    readOnly: true,
                                    controller: reading2Controller,
                                    onTap: () {
                                      fullScreenKeyboard(
                                          context, reading2Controller.text,
                                          (text) {
                                        reading2Controller.text = text;
                                        info.reading2 = text;
                                        Constants.inspection.basicInformation ??
                                            [];
                                        bool found = false;
                                        for (BasicInformation item in Constants
                                                .inspection.basicInformation ??
                                            []) {
                                          if (item.metertype == 'Gas') {
                                            item.reading2 = text;
                                            found = true;
                                          }
                                        }
                                        if (!found) {
                                          Constants.inspection.basicInformation
                                              ?.add(info);
                                        }
                                        Constants.myLocalDB.put(
                                            Constants.currentInspectionId,
                                            (Constants.inspection.toJson()));
                                      });
                                    },
                                    // onChanged: (s) {
                                    //
                                    //   debugPrint(
                                    //       '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                    // debugPrint('!@# 0');
                                    // if(Constants.inspection.basicInformation != null){
                                    //   debugPrint('!@# 1');
                                    //
                                    //   for(int i=0; i<(Constants.inspection.basicInformation ?? []).length; i++){
                                    //     if(Constants.inspection.basicInformation?[i].metertype == 'Electricity'){
                                    //       Constants.inspection.basicInformation?[i].reading1 = s;
                                    //     } else {
                                    //
                                    //       info.metertype = 'Electricity';
                                    //       info.reading1 = s;
                                    //       Constants.inspection.basicInformation?.add(info);
                                    //       Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                    //     }
                                    //     debugPrint('Basic inspection: ${Constants.inspection.basicInformation}');
                                    //     Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                    //     debugPrint('inspection 12: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                    //   }
                                    //
                                    // }
                                    // else{
                                    //   debugPrint('!@# -1');
                                    //
                                    //   Constants.inspection.basicInformation = [];
                                    //   BasicInformation info = BasicInformation();
                                    //   info.metertype = 'Electricity';
                                    //   info.reading1 = s;
                                    //   Constants.inspection.basicInformation?.add(info);
                                    //   Constants.myLocalDB.put(Constants.currentInspectionId, (Constants.inspection.toJson()));
                                    //   debugPrint('inspection: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                    // }

                                    // basicinformation.reading1 = s;
                                    // basicInfooo.addAll({'reading1': reading1Controller.text});
                                    //
                                    // List items = Constants.myLocalDB.get('basicinformation');
                                    // bool found = false;
                                    // for(var item in items) {
                                    //   if(item['metertype'] == 'Electricity') {
                                    //     int index = items.indexOf(item);
                                    //     Constants.myLocalDB.get('basicinformation')[index]['reading1'] = s;
                                    //     found = true;
                                    //     break;
                                    //   }
                                    // }
                                    // if(!found) {
                                    //   Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                                    // }
                                    // debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                                    // if (basicInfo.updatedFascade == null){
                                    //   basicInfo.setUpdatedFascade(Basicinformation(
                                    //     metertype: 'Fascade',
                                    //     description: s,
                                    //   ));
                                    // }else {
                                    //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                                    // }
                                    //},
                                    // onChanged: (s){
                                    //   basicinformation.reading2 = s;
                                    //   basicInfooo.addAll({'reading2': reading2Controller.text});
                                    //
                                    //   List items = Constants.myLocalDB.get('basicinformation');
                                    //   bool found = false;
                                    //   for(var item in items) {
                                    //     if(item['metertype'] == 'Gas') {
                                    //       int index = items.indexOf(item);
                                    //       Constants.myLocalDB.get('basicinformation')[index]['reading2'] = s;
                                    //       found = true;
                                    //       break;
                                    //     }
                                    //   }
                                    //   if(!found) {
                                    //     Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                                    //   }
                                    //   debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                                    //   // if (basicInfo.updatedFascade == null){
                                    //   //   basicInfo.setUpdatedFascade(Basicinformation(
                                    //   //     metertype: 'Fascade',
                                    //   //     description: s,
                                    //   //   ));
                                    //   // }else {
                                    //   //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                                    //   // }
                                    // },
                                    decoration: InputDecoration(
                                      hintText: 'ID of Equipment'.trr,
                                      hintStyle: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.text.withOpacity(
                                          0.3,
                                        ),
                                      ),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    //
                    // Row(
                    //   children: [
                    //     Column(
                    //       children: [
                    //         Padding(
                    //           padding: const EdgeInsets.only(left: 15, top: 7),
                    //           child: Container(
                    //             width: 10,
                    //             height: 10,
                    //             decoration: BoxDecoration(
                    //               shape: BoxShape.circle,
                    //               border: Border.all(
                    //                 color: AppColors.divider,
                    //                 width: 1.5,
                    //               ),
                    //             ),
                    //             child: const CircleAvatar(
                    //               backgroundColor: AppColors.container,
                    //               radius: 5,
                    //             ),
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //     Column(
                    //       children: [
                    //         Padding(
                    //           padding: const EdgeInsets.only(
                    //             left: 5,
                    //             top: 6,
                    //           ),
                    //           child: Text(
                    //             "I was not able to access the equipment",
                    //             style: TextStyle(
                    //               fontSize: 9,
                    //               fontWeight: FontWeight.w400,
                    //               color: AppColors.text.withOpacity(
                    //                 0.5,
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ],
                    // ),
                    //

                    Row(
                      children: [
                        Flexible(
                          child: Theme(
                            data: ThemeData(
                              checkboxTheme: const CheckboxThemeData(
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    color: AppColors.text,
                                  ),
                                ),
                              ),
                            ),
                            child: Transform.scale(
                              scale: 0.7,
                              child: Checkbox(
                                value: notAbleToAccess,
                                onChanged: (value) => setState(() {
                                  notAbleToAccess = value!;
                                  info.noTableToAccess = notAbleToAccess;
                                  //Constants.inspection.basicInformation ?? [];
                                  bool found = false;
                                  for (BasicInformation item in Constants
                                          .inspection.basicInformation ??
                                      []) {
                                    if (item.metertype == 'Gas') {
                                      item.noTableToAccess = notAbleToAccess;
                                      found = true;
                                    }
                                  }
                                  if (!found) {
                                    Constants.inspection.basicInformation
                                        ?.add(info);
                                  }
                                  Debug("gas_desc", [
                                    Constants.currentInspectionId,
                                    found,
                                    Constants.inspection.toJson()
                                  ]);
                                  Constants.myLocalDB.put(
                                      Constants.currentInspectionId,
                                      (Constants.inspection.toJson()));
                                  Debug.info(
                                      '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                }),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          "I was not able to access the equipment",
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w400,
                            color: AppColors.text.withOpacity(
                              0.5,
                            ),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      children: [
                        Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 15,
                              ),
                              child: Container(
                                width: 455,
                                height: 36,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    3,
                                  ),
                                  border: Border.all(
                                    color: AppColors.divider,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 5,
                                    bottom: 12,
                                  ),
                                  child: TextFormField(
                                    showCursor: true,
                                    readOnly: true,
                                    controller: descriptionsController,
                                    onTap: () {
                                      fullScreenKeyboard(
                                          context, descriptionsController.text,
                                          (text) {
                                        descriptionsController.text = text;
                                        info.description = text;

                                        Constants.inspection.basicInformation ??
                                            [];
                                        bool found = false;
                                        for (BasicInformation item in Constants
                                                .inspection.basicInformation ??
                                            []) {
                                          if (item.metertype == 'Gas') {
                                            item.description = text;
                                            found = true;
                                          }
                                        }
                                        if (!found) {
                                          Constants.inspection.basicInformation
                                              ?.add(info);
                                        }
                                        Constants.myLocalDB.put(
                                            Constants.currentInspectionId,
                                            (Constants.inspection.toJson()));
                                      });
                                    },
                                    onChanged: (s) {
                                      info.description = s;
                                      Constants.inspection.basicInformation ??
                                          [];
                                      bool found = false;
                                      for (BasicInformation item in Constants
                                              .inspection.basicInformation ??
                                          []) {
                                        if (item.metertype == 'Gas') {
                                          item.description = s;
                                          found = true;
                                        }
                                      }
                                      if (!found) {
                                        Constants.inspection.basicInformation
                                            ?.add(info);
                                      }
                                      Constants.myLocalDB.put(
                                          Constants.currentInspectionId,
                                          (Constants.inspection.toJson()));
                                      debugPrint(
                                          '@1: ${Constants.myLocalDB.get(Constants.currentInspectionId)}');
                                    },
                                    // onChanged: (s){
                                    //   basicinformation.description = s;
                                    //   basicInfooo.addAll({'description': descriptionsController.text});
                                    //
                                    //   List items = Constants.myLocalDB.get('basicinformation');
                                    //   bool found = false;
                                    //   for(var item in items) {
                                    //     if(item['metertype'] == 'Gas') {
                                    //       int index = items.indexOf(item);
                                    //       Constants.myLocalDB.get('basicinformation')[index]['description'] = s;
                                    //       found = true;
                                    //       break;
                                    //     }
                                    //   }
                                    //   if(!found) {
                                    //     Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                                    //   }
                                    //   debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                                    //   // if (basicInfo.updatedFascade == null){
                                    //   //   basicInfo.setUpdatedFascade(Basicinformation(
                                    //   //     metertype: 'Fascade',
                                    //   //     description: s,
                                    //   //   ));
                                    //   // }else {
                                    //   //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                                    //   // }
                                    // },

                                    decoration: InputDecoration(
                                      hintText: 'Observation'.trr,
                                      hintStyle: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.text.withOpacity(
                                          0.3,
                                        ),
                                      ),
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.shortestSide < 600
                            ? 0.700 * screenWidth
                            : 0.05 * screenWidth,
                        child: const CameraModule(
                          tabName: 'Basics',
                          sideTabName: 'Gas',
                        ),
                      ),
                    ),

                    // GridView.builder(
                    //   itemCount: 1 + (basicInfo.updatedGas?.basicPhotos?.length??00),
                    //   shrinkWrap: true,
                    //   padding: const EdgeInsets.all(5),
                    //   physics: const NeverScrollableScrollPhysics(),
                    //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    //     crossAxisCount: 4,
                    //     crossAxisSpacing: 5.0,
                    //     mainAxisSpacing: 5.0,
                    //   ),
                    //   itemBuilder: (BuildContext context, int index){
                    //     if (index == 0) {
                    //       return GestureDetector(
                    //         onTap: () async {
                    //           await Navigator.push(
                    //             context,
                    //             MaterialPageRoute(
                    //               builder: (context) => CameraPage(
                    //                 onCapture: (XFile? capturedImage, XFile? capturedVideo)async {
                    //                   if (capturedImage != null) {
                    //                     APICalls apiCalls = APICalls(path: 'upload-file', file: File(capturedImage.path));
                    //                     await apiCalls.multipartPostData(multipartBody: {'file' : capturedImage.name}).then((uploadFile) {
                    //                       if (uploadFile.containsKey('status') && uploadFile['status'] == 'success'){
                    //                         if (basicInfo.updatedGas == null) {
                    //                           basicInfo.setUpdatedGas(Basicinformation(metertype: 'Gas'));
                    //                         }
                    //                         if(basicInfo.updatedGas!.basicPhotos == null){
                    //                           basicInfo.setUpdatedGas(basicInfo.updatedGas!.copyWith(basicPhotos: <String>[]));
                    //                         }
                    //                         basicInfo.setUpdatedGas(basicInfo.updatedGas?.copyWith(basicPhotos: List.from([...?basicInfo.updatedGas?.basicPhotos,uploadFile['file']])));
                    //                         basicInfo.upd();
                    //                       }
                    //                     });
                    //                   }
                    //                 },
                    //               ),
                    //             ),
                    //           );
                    //         },
                    //         child: Column(
                    //           children: [
                    //             const Text(
                    //               "Photos",
                    //               style: TextStyle(
                    //                 fontSize: 12,
                    //                 fontWeight: FontWeight.w600,
                    //                 color: Colors.black,
                    //               ),
                    //             ),
                    //             Container(
                    //               height: 85,
                    //               width: 112,
                    //               decoration: BoxDecoration(
                    //                 color: AppColors.imagebox,
                    //                 borderRadius: BorderRadius.circular(3),
                    //               ),
                    //               child: Image.asset(
                    //                 "assets/camera.png",
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //       );
                    //     }
                    //     print('BASIC PHOTOS LENGTH: ${(basicInfo.updatedGas?.basicPhotos?.length??0)} ${basicInfo.updatedGas?.basicPhotos}');
                    //
                    //     if (basicInfo.updatedGas != null &&
                    //         basicInfo.updatedGas!.basicPhotos != null &&
                    //         basicInfo.updatedGas!.basicPhotos!.isNotEmpty) {
                    //       if (basicInfo.updatedGas!.basicPhotos![index-1].endsWith('.mp4')){
                    //         return GestureDetector(
                    //           onTap: () {
                    //             Navigator.push(
                    //               context,
                    //               MaterialPageRoute(
                    //                 builder: (context) => VideoPlayerWidget(
                    //                   videoPath: basicInfo.updatedGas!.basicPhotos![index - 1],
                    //                 ),
                    //               ),
                    //             );
                    //           },
                    //           child: Stack(
                    //             alignment: Alignment.center,
                    //             children: [
                    //               VideoPlayerWidget(
                    //                 videoPath: basicInfo.updatedGas!.basicPhotos![index - 1],
                    //               ),
                    //               const Center(
                    //                 child: Icon(
                    //                   Icons.play_arrow,
                    //                   size: 50,
                    //                   color: Colors.white,
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //         );
                    //       }
                    //       return Container(
                    //         padding: const EdgeInsets.all(8.0),
                    //         decoration: BoxDecoration(
                    //             border: Border.all(color: Colors.black)
                    //         ),
                    //         child:
                    //         // Container(color: Colors.green,)
                    //
                    //         Image.network(
                    //           basicInfo.updatedGas!.basicPhotos![index-1],
                    //         ),
                    //       );
                    //     }
                    //     return Container(color: Colors.red, child: Text(index.toString()),);
                    //   },
                    // ),

                    // GridView.builder(
                    //   itemCount: updatedGasData['basic_photos'].length + 1,
                    //   shrinkWrap: true,
                    //   padding: const EdgeInsets.all(5),
                    //   physics: const NeverScrollableScrollPhysics(),
                    //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    //     crossAxisCount: 4,
                    //     crossAxisSpacing: 5.0,
                    //     mainAxisSpacing: 5.0,
                    //   ),
                    //   itemBuilder: (BuildContext context, int index){
                    //     if (index == 0) {
                    //       return GestureDetector(
                    //         onTap: () async {
                    //           await Navigator.push(
                    //             context,
                    //             MaterialPageRoute(
                    //               builder: (context) => CameraPage(
                    //                 onCapture: (XFile? capturedImage, XFile? capturedVideo)async {
                    //                   if (capturedImage != null) {
                    //                     APICalls apiCalls = APICalls(path: 'upload-file', file: File(capturedImage.path));
                    //                     await apiCalls.multipartPostData(multipartBody: {'file' : capturedImage.name}).then((uploadFile) {
                    //                       if (uploadFile.containsKey('status') && uploadFile['status'] == 'success'){
                    //                         setState(() {
                    //                           updatedGasData['basic_photos'].add(uploadFile['file']);
                    //                         });
                    //                       }
                    //                     });
                    //                   }
                    //                 },
                    //               ),
                    //             ),
                    //           );
                    //         },
                    //         child: Column(
                    //           children: [
                    //             const Text(
                    //               "Photos",
                    //               style: TextStyle(
                    //                 fontSize: 12,
                    //                 fontWeight: FontWeight.w600,
                    //                 color: Colors.black,
                    //               ),
                    //             ),
                    //             Container(
                    //               height: 85,
                    //               width: 112,
                    //               decoration: BoxDecoration(
                    //                 color: AppColors.imagebox,
                    //                 borderRadius: BorderRadius.circular(3),
                    //               ),
                    //               child: Image.asset(
                    //                 "assets/camera.png",
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //       );
                    //     }
                    //
                    //     if (updatedGasData['basic_photos'][index-1].endsWith('.mp4')){
                    //       return GestureDetector(
                    //         onTap: () {
                    //           Navigator.push(
                    //             context,
                    //             MaterialPageRoute(
                    //               builder: (context) => VideoPlayerWidget(
                    //                 videoPath: updatedGasData['basic_photos'][index - 1],
                    //               ),
                    //             ),
                    //           );
                    //         },
                    //         child: Stack(
                    //           alignment: Alignment.center,
                    //           children: [
                    //             VideoPlayerWidget(
                    //               videoPath: updatedGasData['basic_photos'][index - 1],
                    //             ),
                    //             const Center(
                    //               child: Icon(
                    //                 Icons.play_arrow,
                    //                 size: 50,
                    //                 color: Colors.white,
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //       );
                    //     }
                    //     if (!updatedGasData['basic_photos'][index-1].endsWith('.mp4')){
                    //       return Container(
                    //         padding: const EdgeInsets.all(8.0),
                    //         decoration: BoxDecoration(
                    //             border: Border.all(color: Colors.black)
                    //         ),
                    //         child: Image.network(
                    //           updatedGasData['basic_photos'][index-1],
                    //         ),
                    //       );
                    //     }
                    //
                    //     return Container(color: Colors.red, child: Text(index.toString()),);
                    //
                    //   },
                    // ),
                  ],
                );
              }),

              // GridView.builder(
              //   itemCount: updatedGasData['basic_photos'].length + 1,
              //   shrinkWrap: true,
              //   padding: const EdgeInsets.all(5),
              //   physics: const NeverScrollableScrollPhysics(),
              //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              //     crossAxisCount: 4,
              //     crossAxisSpacing: 5.0,
              //     mainAxisSpacing: 5.0,
              //   ),
              //   itemBuilder: (BuildContext context, int index){
              //     if (index == 0) {
              //       return GestureDetector(
              //         onTap: () async {
              //           await Navigator.push(
              //             context,
              //             MaterialPageRoute(
              //               builder: (context) => CameraPage(
              //                 onCapture: (XFile? capturedImage, XFile? capturedVideo)async {
              //                   if (capturedImage != null) {
              //                     APICalls apiCalls = APICalls(path: 'upload-file', file: File(capturedImage.path));
              //                     await apiCalls.multipartPostData(multipartBody: {'file' : capturedImage.name}).then((uploadFile) {
              //                       if (uploadFile.containsKey('status') && uploadFile['status'] == 'success'){
              //                         setState(() {
              //                           updatedGasData['basic_photos'].add(uploadFile['file']);
              //                         });
              //                       }
              //                     });
              //                   }
              //                 },
              //               ),
              //             ),
              //           );
              //         },
              //         child: Column(
              //           children: [
              //             const Text(
              //               "Photos",
              //               style: TextStyle(
              //                 fontSize: 12,
              //                 fontWeight: FontWeight.w600,
              //                 color: Colors.black,
              //               ),
              //             ),
              //             Container(
              //               height: 85,
              //               width: 112,
              //               decoration: BoxDecoration(
              //                 color: AppColors.imagebox,
              //                 borderRadius: BorderRadius.circular(3),
              //               ),
              //               child: Image.asset(
              //                 "assets/camera.png",
              //               ),
              //             ),
              //           ],
              //         ),
              //       );
              //     }
              //
              //     if (updatedGasData['basic_photos'][index-1].endsWith('.mp4')){
              //       return GestureDetector(
              //         onTap: () {
              //           Navigator.push(
              //             context,
              //             MaterialPageRoute(
              //               builder: (context) => VideoPlayerWidget(
              //                 videoPath: updatedGasData['basic_photos'][index - 1],
              //               ),
              //             ),
              //           );
              //         },
              //         child: Stack(
              //           alignment: Alignment.center,
              //           children: [
              //             VideoPlayerWidget(
              //               videoPath: updatedGasData['basic_photos'][index - 1],
              //             ),
              //             const Center(
              //               child: Icon(
              //                 Icons.play_arrow,
              //                 size: 50,
              //                 color: Colors.white,
              //               ),
              //             ),
              //           ],
              //         ),
              //       );
              //     }
              //     if (!updatedGasData['basic_photos'][index-1].endsWith('.mp4')){
              //       return Container(
              //         padding: const EdgeInsets.all(8.0),
              //         decoration: BoxDecoration(
              //             border: Border.all(color: Colors.black)
              //         ),
              //         child: Image.network(
              //           updatedGasData['basic_photos'][index-1],
              //         ),
              //       );
              //     }
              //
              //     return Container(color: Colors.red, child: Text(index.toString()),);
              //
              //   },
              // ),

              // Padding(
              //   padding: const EdgeInsets.only(left: 15),
              //   child: CameraModule(),
              //   // child: CameraModule(
              //   //   selectedImages: selectedImages,
              //   //   selectedImageIndex: selectedImageIndex,
              //   //   onImageCaptured: (File? imageFile) {
              //   //     setState(() {
              //   //       if (imageFile != null && selectedImageIndex < 7) {
              //   //         selectedImages[selectedImageIndex] = imageFile;
              //   //         selectedImageIndex++;
              //   //       }
              //   //     });
              //   //   },
              //   // ),
              // ),
              // const SizedBox(
              //   height: 10,
              // ),
              // Row(
              //   children: [
              //     for (int i = 3; i < 7; i++)
              //       Container(
              //         height: 85,
              //         width: 102,
              //         margin: const EdgeInsets.only(right: 15),
              //         child: selectedImages[i] != null
              //             ? Image.file(selectedImages[i]!)
              //             : null,
              //       ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
