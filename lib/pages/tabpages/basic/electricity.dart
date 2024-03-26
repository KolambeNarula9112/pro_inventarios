import 'dart:io';

import 'package:camera/camera.dart';
import 'package:fabioo/component/camera/camera.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/pages/tabpages/basic/updated_basic_information_data.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../component/camera/camera_modeule.dart';
import '../../../theme/color.dart';

class Electricity extends StatefulWidget {
  // Basicinformation? electricityList;
  final String id;
  const Electricity({super.key,required this.id});


  @override
  State<Electricity> createState() => _ElectricityState();
}

class _ElectricityState extends State<Electricity> {
  final BasicInformationController basicInfo = Get.find<BasicInformationController>();


  TextEditingController reading1Controller = TextEditingController();
  TextEditingController reading2Controller = TextEditingController();
  TextEditingController descriptionsController = TextEditingController();

  // store data hive
  Map basicInfooo = {};
  Basicinformation basicinformation = Basicinformation();

 


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    basicInfooo.addAll({'metertype': 'Electricity'});
    debugPrint('123 ${Constants.myLocalDB.get('basicinformation')}');

    List items = Constants.myLocalDB.get('basicinformation');
    bool found = false;
    for(var item in items) {
      if(item['metertype'] == 'Electricity') {
        int index = items.indexOf(item);
        reading1Controller = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[index]['reading1']);
        reading2Controller = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[index]['reading2']);
        descriptionsController = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[index]['description']);
        found = true;
        break;
      }
    }
    if(!found) {
      reading1Controller = TextEditingController();
      reading2Controller = TextEditingController();
      descriptionsController = TextEditingController();
    }





    // if(Constants.myLocalDB.get('basicinformation') != null && Constants.myLocalDB.get('basicinformation').isNotEmpty) {
    //   reading1Controller = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[0]['reading1']);
    //   reading2Controller = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[0]['reading2']);
    //   descriptionsController = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[0]['description']);
    // }

    // if (basicInfo.updatedElectricity != null && basicInfo.updatedElectricity!.reading1 != null && basicInfo.updatedElectricity!.reading2 != null && basicInfo.updatedElectricity!.description != null ){
    //    reading1Controller.text = basicInfo.updatedElectricity!.reading1!;
    //    reading2Controller.text = basicInfo.updatedElectricity!.reading2!;
    //    descriptionsController.text = basicInfo.updatedElectricity!.description!;
    // }


    basicInfo.fatchToLocalStorage('${basicInfo.updatedElectricity?.sId}');
    //print('@@savedata${basicInfo.fatchToLocalStorage('${basicInfo.updatedElectricity?.sId}')}');
    basicInfo.upd();






    // updatedElectricityData = widget.electricityList?.toJson()??{};
    // if (widget.electricityList == null){
    //   if (!updatedElectricityData.containsKey('metertype')){
    //      updatedElectricityData['metertype'] = 'Electricity';
    //      updatedElectricityData['reading1'] = '';
    //      updatedElectricityData['reading2'] = '';
    //      updatedElectricityData['description'] = '';
    //      updatedElectricityData['basic_photos'] = <String>[];
    //   }
    //   // if (!updatedElectricityData.containsKey('basic_photos')){
    //   //     updatedElectricityData['basic_photos'] = <String>[];
    //   // }

    }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    basicInfo.saveToLocalStorage('${basicInfo.updatedElectricity?.sId}');
    basicInfo.upd();
    reading1Controller.dispose();
    reading2Controller.dispose();
    descriptionsController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: 15,
                      ),
                      child: Text(
                        "Reading 1",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 200,
                ),
                Column(
                  children: [
                    Text(
                      "Reading 2",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(
              height: 5,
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
                          padding: const EdgeInsets.only(left: 5),
                          child: TextFormField(
                            controller: reading1Controller,
                            // onChanged: (s){
                            //   if (basicInfo.updatedElectricity == null){
                            //     basicInfo.setUpdatedElectricity(Basicinformation(
                            //       metertype: 'Electricity',
                            //       reading1: s,
                            //     ));
                            //   }else {
                            //     basicInfo.setUpdatedElectricity(basicInfo.updatedElectricity!.copyWith(reading1: s));
                            //   }
                            // },
                            onChanged: (s){
                              basicinformation.reading1 = s;
                              basicInfooo.addAll({'reading1': reading1Controller.text});

                              List items = Constants.myLocalDB.get('basicinformation');
                              bool found = false;
                              for(var item in items) {
                                if(item['metertype'] == 'Electricity') {
                                  int index = items.indexOf(item);
                                  Constants.myLocalDB.get('basicinformation')[index]['reading1'] = s;
                                  found = true;
                                  break;
                                }
                              }
                              if(!found) {
                                Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                              }
                              debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                              // if (basicInfo.updatedFascade == null){
                              //   basicInfo.setUpdatedFascade(Basicinformation(
                              //     metertype: 'Fascade',
                              //     description: s,
                              //   ));
                              // }else {
                              //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                              // }
                            },
                            decoration: InputDecoration(
                              hintText: 'Write Reading',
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
                          padding: const EdgeInsets.only(left: 5),
                          child: TextFormField(
                            controller: reading2Controller,
                            onChanged: (s){
                              basicinformation.reading2 = s;
                              basicInfooo.addAll({'reading2': reading2Controller.text});

                              List items = Constants.myLocalDB.get('basicinformation');
                              bool found = false;
                              for(var item in items) {
                                if(item['metertype'] == 'Electricity') {
                                  int index = items.indexOf(item);
                                  Constants.myLocalDB.get('basicinformation')[index]['reading2'] = s;
                                  found = true;
                                  break;
                                }
                              }
                              if(!found) {
                                Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                              }
                              debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                              // if (basicInfo.updatedFascade == null){
                              //   basicInfo.setUpdatedFascade(Basicinformation(
                              //     metertype: 'Fascade',
                              //     description: s,
                              //   ));
                              // }else {
                              //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                              // }
                            },
                            // onChanged: (s){
                            //   if (basicInfo.updatedElectricity == null){
                            //     basicInfo.setUpdatedElectricity(Basicinformation(
                            //       metertype: 'Electricity',
                            //       reading2: s,
                            //     ));
                            //   }else {
                            //     basicInfo.setUpdatedElectricity(basicInfo.updatedElectricity!.copyWith(reading2: s));
                            //   }
                            // },
                            decoration: InputDecoration(
                              hintText: 'Write Reading',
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
            Row(
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15, top: 7),
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.divider,
                            width: 1.5,
                          ),
                        ),
                        child: const CircleAvatar(
                          backgroundColor: AppColors.container,
                          radius: 5,
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 5,
                        top: 6,
                      ),
                      child: Text(
                        "I was not able to access the equipment",
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w400,
                          color: AppColors.text.withOpacity(
                            0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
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
                            bottom: 3,
                          ),
                          child: TextFormField(
                            controller: descriptionsController,
                            onChanged: (s){
                              basicinformation.description = s;
                              basicInfooo.addAll({'description': descriptionsController.text});

                              List items = Constants.myLocalDB.get('basicinformation');
                              bool found = false;
                              for(var item in items) {
                                if(item['metertype'] == 'Electricity') {
                                  int index = items.indexOf(item);
                                  Constants.myLocalDB.get('basicinformation')[index]['description'] = s;
                                  found = true;
                                  break;
                                }
                              }
                              if(!found) {
                                Constants.myLocalDB.get('basicinformation').add(basicInfooo);
                              }
                              debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
                              // if (basicInfo.updatedFascade == null){
                              //   basicInfo.setUpdatedFascade(Basicinformation(
                              //     metertype: 'Fascade',
                              //     description: s,
                              //   ));
                              // }else {
                              //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
                              // }
                            },
                            // onChanged: (s){
                            //   if (basicInfo.updatedElectricity == null){
                            //     basicInfo.setUpdatedElectricity(Basicinformation(
                            //       metertype: 'Electricity',
                            //       description: s,
                            //     ));
                            //   }else {
                            //     basicInfo.setUpdatedElectricity(basicInfo.updatedElectricity!.copyWith(description: s));
                            //   }
                            // },
                            decoration: InputDecoration(
                              hintText: 'Observation',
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
              child: Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.700 * screenWidth
                    : 0.05 * screenWidth,
                child: const CameraModule(
                  tabName: 'Basics',
                  sideTabName: 'Electricity',
                ),
              ),
            ),


            // GetBuilder<BasicInformationController>(
            //     builder: (electricControler) {
            //       // reading1Controller.text = electricControler.updatedElectricity?.reading1??'';
            //       // reading2Controller.text = electricControler.updatedElectricity?.reading2??'';
            //       // descriptionsController.text = electricControler.updatedElectricity?.description??'';
            //       return
            //         Column(
            //           children: [
            //             Row(
            //               children: [
            //                 Column(
            //                   children: [
            //                     Padding(
            //                       padding: const EdgeInsets.only(
            //                         left: 15,
            //                       ),
            //                       child: Container(
            //                         width: 200,
            //                         height: 30,
            //                         decoration: BoxDecoration(
            //                           borderRadius: BorderRadius.circular(
            //                             3,
            //                           ),
            //                           border: Border.all(
            //                             color: AppColors.divider,
            //                           ),
            //                         ),
            //                         child: Padding(
            //                           padding: const EdgeInsets.only(left: 5),
            //                           child: TextFormField(
            //                             controller: reading1Controller,
            //                             // onChanged: (s){
            //                             //   if (basicInfo.updatedElectricity == null){
            //                             //     basicInfo.setUpdatedElectricity(Basicinformation(
            //                             //       metertype: 'Electricity',
            //                             //       reading1: s,
            //                             //     ));
            //                             //   }else {
            //                             //     basicInfo.setUpdatedElectricity(basicInfo.updatedElectricity!.copyWith(reading1: s));
            //                             //   }
            //                             // },
            //                             onChanged: (s){
            //                               basicinformation.reading1 = s;
            //                               basicInfooo.addAll({'reading1': reading1Controller.text});
            //
            //                               List items = Constants.myLocalDB.get('basicinformation');
            //                               bool found = false;
            //                               for(var item in items) {
            //                                 if(item['metertype'] == 'Electricity') {
            //                                   int index = items.indexOf(item);
            //                                   Constants.myLocalDB.get('basicinformation')[index]['reading1'] = s;
            //                                   found = true;
            //                                   break;
            //                                 }
            //                               }
            //                               if(!found) {
            //                                 Constants.myLocalDB.get('basicinformation').add(basicInfooo);
            //                               }
            //                               debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
            //                               // if (basicInfo.updatedFascade == null){
            //                               //   basicInfo.setUpdatedFascade(Basicinformation(
            //                               //     metertype: 'Fascade',
            //                               //     description: s,
            //                               //   ));
            //                               // }else {
            //                               //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
            //                               // }
            //                             },
            //                             decoration: InputDecoration(
            //                               hintText: 'Write Reading',
            //                               hintStyle: TextStyle(
            //                                 fontSize: 12,
            //                                 fontWeight: FontWeight.w400,
            //                                 color: AppColors.text.withOpacity(
            //                                   0.3,
            //                                 ),
            //                               ),
            //                               border: InputBorder.none,
            //                             ),
            //                           ),
            //                         ),
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //                 const SizedBox(
            //                   width: 40,
            //                 ),
            //                 Column(
            //                   children: [
            //                     Padding(
            //                       padding: const EdgeInsets.only(
            //                         left: 15,
            //                       ),
            //                       child: Container(
            //                         width: 200,
            //                         height: 30,
            //                         decoration: BoxDecoration(
            //                           borderRadius: BorderRadius.circular(
            //                             3,
            //                           ),
            //                           border: Border.all(
            //                             color: AppColors.divider,
            //                           ),
            //                         ),
            //                         child: Padding(
            //                           padding: const EdgeInsets.only(left: 5),
            //                           child: TextFormField(
            //                             controller: reading2Controller,
            //                             onChanged: (s){
            //                               basicinformation.reading2 = s;
            //                               basicInfooo.addAll({'reading2': reading2Controller.text});
            //
            //                               List items = Constants.myLocalDB.get('basicinformation');
            //                               bool found = false;
            //                               for(var item in items) {
            //                                 if(item['metertype'] == 'Electricity') {
            //                                   int index = items.indexOf(item);
            //                                   Constants.myLocalDB.get('basicinformation')[index]['reading2'] = s;
            //                                   found = true;
            //                                   break;
            //                                 }
            //                               }
            //                               if(!found) {
            //                                 Constants.myLocalDB.get('basicinformation').add(basicInfooo);
            //                               }
            //                               debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
            //                               // if (basicInfo.updatedFascade == null){
            //                               //   basicInfo.setUpdatedFascade(Basicinformation(
            //                               //     metertype: 'Fascade',
            //                               //     description: s,
            //                               //   ));
            //                               // }else {
            //                               //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
            //                               // }
            //                             },
            //                             // onChanged: (s){
            //                             //   if (basicInfo.updatedElectricity == null){
            //                             //     basicInfo.setUpdatedElectricity(Basicinformation(
            //                             //       metertype: 'Electricity',
            //                             //       reading2: s,
            //                             //     ));
            //                             //   }else {
            //                             //     basicInfo.setUpdatedElectricity(basicInfo.updatedElectricity!.copyWith(reading2: s));
            //                             //   }
            //                             // },
            //                             decoration: InputDecoration(
            //                               hintText: 'Write Reading',
            //                               hintStyle: TextStyle(
            //                                 fontSize: 12,
            //                                 fontWeight: FontWeight.w400,
            //                                 color: AppColors.text.withOpacity(
            //                                   0.3,
            //                                 ),
            //                               ),
            //                               border: InputBorder.none,
            //                             ),
            //                           ),
            //                         ),
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //               ],
            //             ),
            //             Row(
            //               children: [
            //                 Column(
            //                   children: [
            //                     Padding(
            //                       padding: const EdgeInsets.only(left: 15, top: 7),
            //                       child: Container(
            //                         width: 10,
            //                         height: 10,
            //                         decoration: BoxDecoration(
            //                           shape: BoxShape.circle,
            //                           border: Border.all(
            //                             color: AppColors.divider,
            //                             width: 1.5,
            //                           ),
            //                         ),
            //                         child: const CircleAvatar(
            //                           backgroundColor: AppColors.container,
            //                           radius: 5,
            //                         ),
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //                 Column(
            //                   children: [
            //                     Padding(
            //                       padding: const EdgeInsets.only(
            //                         left: 5,
            //                         top: 6,
            //                       ),
            //                       child: Text(
            //                         "I was not able to access the equipment",
            //                         style: TextStyle(
            //                           fontSize: 9,
            //                           fontWeight: FontWeight.w400,
            //                           color: AppColors.text.withOpacity(
            //                             0.5,
            //                           ),
            //                         ),
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //               ],
            //             ),
            //             const SizedBox(
            //               height: 15,
            //             ),
            //             Row(
            //               children: [
            //                 Column(
            //                   children: [
            //                     Padding(
            //                       padding: const EdgeInsets.only(
            //                         left: 15,
            //                       ),
            //                       child: Container(
            //                         width: 455,
            //                         height: 36,
            //                         decoration: BoxDecoration(
            //                           borderRadius: BorderRadius.circular(
            //                             3,
            //                           ),
            //                           border: Border.all(
            //                             color: AppColors.divider,
            //                           ),
            //                         ),
            //                         child: Padding(
            //                           padding: const EdgeInsets.only(
            //                             left: 5,
            //                             bottom: 3,
            //                           ),
            //                           child: TextFormField(
            //                             controller: descriptionsController,
            //                             onChanged: (s){
            //                               basicinformation.description = s;
            //                               basicInfooo.addAll({'description': descriptionsController.text});
            //
            //                               List items = Constants.myLocalDB.get('basicinformation');
            //                               bool found = false;
            //                               for(var item in items) {
            //                                 if(item['metertype'] == 'Electricity') {
            //                                   int index = items.indexOf(item);
            //                                   Constants.myLocalDB.get('basicinformation')[index]['description'] = s;
            //                                   found = true;
            //                                   break;
            //                                 }
            //                               }
            //                               if(!found) {
            //                                 Constants.myLocalDB.get('basicinformation').add(basicInfooo);
            //                               }
            //                               debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
            //                               // if (basicInfo.updatedFascade == null){
            //                               //   basicInfo.setUpdatedFascade(Basicinformation(
            //                               //     metertype: 'Fascade',
            //                               //     description: s,
            //                               //   ));
            //                               // }else {
            //                               //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
            //                               // }
            //                             },
            //                             // onChanged: (s){
            //                             //   if (basicInfo.updatedElectricity == null){
            //                             //     basicInfo.setUpdatedElectricity(Basicinformation(
            //                             //       metertype: 'Electricity',
            //                             //       description: s,
            //                             //     ));
            //                             //   }else {
            //                             //     basicInfo.setUpdatedElectricity(basicInfo.updatedElectricity!.copyWith(description: s));
            //                             //   }
            //                             // },
            //                             decoration: InputDecoration(
            //                               hintText: 'Observation',
            //                               hintStyle: TextStyle(
            //                                 fontSize: 12,
            //                                 fontWeight: FontWeight.w400,
            //                                 color: AppColors.text.withOpacity(
            //                                   0.3,
            //                                 ),
            //                               ),
            //                               border: InputBorder.none,
            //                             ),
            //                           ),
            //                         ),
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //               ],
            //             ),
            //             const SizedBox(
            //               height: 10,
            //             ),
            //
            //             Padding(
            //               padding: const EdgeInsets.only(left: 15),
            //               child: Container(
            //                 width: MediaQuery.of(context).size.shortestSide < 600
            //                     ? 0.700 * screenWidth
            //                     : 0.05 * screenWidth,
            //                 child: const CameraModule(
            //                   tabName: 'Basics',
            //                   sideTabName: 'Electricity',
            //                 ),
            //               ),
            //             ),
            //
            //
            //             // GridView.builder(
            //             //   itemCount: 1 + (basicInfo.updatedElectricity?.basicPhotos?.length??00),
            //             //   shrinkWrap: true,
            //             //   padding: const EdgeInsets.all(5),
            //             //   physics: const NeverScrollableScrollPhysics(),
            //             //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            //             //     crossAxisCount: 4,
            //             //     crossAxisSpacing: 5.0,
            //             //     mainAxisSpacing: 5.0,
            //             //   ),
            //             //   itemBuilder: (BuildContext context, int index){
            //             //     if (index == 0) {
            //             //       return GestureDetector(
            //             //         onTap: () async {
            //             //           await Navigator.push(
            //             //             context,
            //             //             MaterialPageRoute(
            //             //               builder: (context) => CameraPage(
            //             //                 onCapture: (XFile? capturedImage, XFile? capturedVideo)async {
            //             //                   if (capturedImage != null) {
            //             //                     APICalls apiCalls = APICalls(path: 'upload-file', file: File(capturedImage.path));
            //             //                     await apiCalls.multipartPostData(multipartBody: {'file' : capturedImage.name}).then((uploadFile) {
            //             //                       if (uploadFile.containsKey('status') && uploadFile['status'] == 'success'){
            //             //                         if (basicInfo.updatedElectricity == null) {
            //             //                           basicInfo.setUpdatedElectricity(Basicinformation(metertype: 'Electricity'));
            //             //                         }
            //             //                         if(basicInfo.updatedElectricity!.basicPhotos == null){
            //             //                           basicInfo.setUpdatedElectricity(basicInfo.updatedElectricity!.copyWith(basicPhotos: <String>[]));
            //             //                         }
            //             //                         basicInfo.setUpdatedElectricity(basicInfo.updatedElectricity?.copyWith(basicPhotos: List.from([...?basicInfo.updatedElectricity?.basicPhotos,uploadFile['file']])));
            //             //                         basicInfo.upd();
            //             //                       }
            //             //                     });
            //             //                   }
            //             //                 },
            //             //               ),
            //             //             ),
            //             //           );
            //             //         },
            //             //         child: Column(
            //             //           children: [
            //             //             const Text(
            //             //               "Photos",
            //             //               style: TextStyle(
            //             //                 fontSize: 12,
            //             //                 fontWeight: FontWeight.w600,
            //             //                 color: Colors.black,
            //             //               ),
            //             //             ),
            //             //             Container(
            //             //               height: 85,
            //             //               width: 112,
            //             //               decoration: BoxDecoration(
            //             //                 color: AppColors.imagebox,
            //             //                 borderRadius: BorderRadius.circular(3),
            //             //               ),
            //             //               child: Image.asset(
            //             //                 "assets/camera.png",
            //             //               ),
            //             //             ),
            //             //           ],
            //             //         ),
            //             //       );
            //             //     }
            //             //     print('BASIC PHOTOS LENGTH: ${(basicInfo.updatedElectricity?.basicPhotos?.length??0)} ${basicInfo.updatedElectricity?.basicPhotos}');
            //             //
            //             //     if (basicInfo.updatedElectricity != null &&
            //             //         basicInfo.updatedElectricity!.basicPhotos != null &&
            //             //         basicInfo.updatedElectricity!.basicPhotos!.isNotEmpty) {
            //             //       if (basicInfo.updatedElectricity!.basicPhotos![index-1].endsWith('.mp4')){
            //             //         return GestureDetector(
            //             //           onTap: () {
            //             //             Navigator.push(
            //             //               context,
            //             //               MaterialPageRoute(
            //             //                 builder: (context) => VideoPlayerWidget(
            //             //                   videoPath: basicInfo.updatedElectricity!.basicPhotos![index - 1],
            //             //                 ),
            //             //               ),
            //             //             );
            //             //           },
            //             //           child: Stack(
            //             //             alignment: Alignment.center,
            //             //             children: [
            //             //               VideoPlayerWidget(
            //             //                 videoPath: basicInfo.updatedElectricity!.basicPhotos![index - 1],
            //             //               ),
            //             //               const Center(
            //             //                 child: Icon(
            //             //                   Icons.play_arrow,
            //             //                   size: 50,
            //             //                   color: Colors.white,
            //             //                 ),
            //             //               ),
            //             //             ],
            //             //           ),
            //             //         );
            //             //       }
            //             //       return Container(
            //             //         padding: const EdgeInsets.all(8.0),
            //             //         decoration: BoxDecoration(
            //             //             border: Border.all(color: Colors.black)
            //             //         ),
            //             //         child:
            //             //         // Container(color: Colors.green,)
            //             //
            //             //         Image.network(
            //             //           basicInfo.updatedElectricity!.basicPhotos![index-1],
            //             //         ),
            //             //       );
            //             //     }
            //             //     return Container(color: Colors.red, child: Text(index.toString()),);
            //             //   },
            //             // ),
            //
            //
            //
            //
            //
            //             // GridView.builder(
            //             //   itemCount: updatedElectricityData['basic_photos'].length + 1,
            //             //   shrinkWrap: true,
            //             //   padding: const EdgeInsets.all(5),
            //             //   physics: const NeverScrollableScrollPhysics(),
            //             //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            //             //     crossAxisCount: 4,
            //             //     crossAxisSpacing: 5.0,
            //             //     mainAxisSpacing: 5.0,
            //             //   ),
            //             //   itemBuilder: (BuildContext context, int index){
            //             //     if (index == 0) {
            //             //       return GestureDetector(
            //             //         onTap: () async {
            //             //           await Navigator.push(
            //             //             context,
            //             //             MaterialPageRoute(
            //             //               builder: (context) => CameraPage(
            //             //                 onCapture: (XFile? capturedImage, XFile? capturedVideo)async {
            //             //                   if (capturedImage != null) {
            //             //                     APICalls apiCalls = APICalls(path: 'upload-file', file: File(capturedImage.path));
            //             //                     await apiCalls.multipartPostData(multipartBody: {'file' : capturedImage.name}).then((uploadFile) {
            //             //                       if (uploadFile.containsKey('status') && uploadFile['status'] == 'success'){
            //             //                         setState(() {
            //             //                           updatedElectricityData['basic_photos'].add(uploadFile['file']);
            //             //                         });
            //             //                       }
            //             //                     });
            //             //                   }
            //             //                 },
            //             //               ),
            //             //             ),
            //             //           );
            //             //         },
            //             //         child: Column(
            //             //           children: [
            //             //             const Text(
            //             //               "Photos",
            //             //               style: TextStyle(
            //             //                 fontSize: 12,
            //             //                 fontWeight: FontWeight.w600,
            //             //                 color: Colors.black,
            //             //               ),
            //             //             ),
            //             //             Container(
            //             //               height: 85,
            //             //               width: 112,
            //             //               decoration: BoxDecoration(
            //             //                 color: AppColors.imagebox,
            //             //                 borderRadius: BorderRadius.circular(3),
            //             //               ),
            //             //               child: Image.asset(
            //             //                 "assets/camera.png",
            //             //               ),
            //             //             ),
            //             //           ],
            //             //         ),
            //             //       );
            //             //     }
            //             //
            //             //     if (updatedElectricityData['basic_photos'][index-1].endsWith('.mp4')){
            //             //       return GestureDetector(
            //             //         onTap: () {
            //             //           Navigator.push(
            //             //             context,
            //             //             MaterialPageRoute(
            //             //               builder: (context) => VideoPlayerWidget(
            //             //                 videoPath: updatedElectricityData['basic_photos'][index - 1],
            //             //               ),
            //             //             ),
            //             //           );
            //             //         },
            //             //         child: Stack(
            //             //           alignment: Alignment.center,
            //             //           children: [
            //             //             VideoPlayerWidget(
            //             //               videoPath: updatedElectricityData['basic_photos'][index - 1],
            //             //             ),
            //             //             const Center(
            //             //               child: Icon(
            //             //                 Icons.play_arrow,
            //             //                 size: 50,
            //             //                 color: Colors.white,
            //             //               ),
            //             //             ),
            //             //           ],
            //             //         ),
            //             //       );
            //             //     }
            //             //     if (!updatedElectricityData['basic_photos'][index-1].endsWith('.mp4')){
            //             //       return Container(
            //             //         padding: const EdgeInsets.all(8.0),
            //             //         decoration: BoxDecoration(
            //             //             border: Border.all(color: Colors.black)
            //             //         ),
            //             //         child: Image.network(
            //             //           updatedElectricityData['basic_photos'][index-1],
            //             //         ),
            //             //       );
            //             //     }
            //             //
            //             //     return Container(color: Colors.red, child: Text(index.toString()),);
            //             //
            //             //   },
            //             // ),
            //           ],
            //         );
            //     }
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
    );
  }

  }



