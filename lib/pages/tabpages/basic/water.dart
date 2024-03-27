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

class Water extends StatefulWidget {
  // Basicinformation? waterList;
  final String id;
  Water({super.key, required this.id});

  @override
  State<Water> createState() => _WaterState();
}

class _WaterState extends State<Water> {

  final BasicInformationController basicInfo = Get.find<BasicInformationController>();
  TextEditingController reading1Controller = TextEditingController();
  TextEditingController reading2Controller = TextEditingController();
  TextEditingController descriptionsController = TextEditingController();


// store data hive
  Map basicInfooo = {};
  Basicinformation basicInformation = Basicinformation();



  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    basicInfooo.addAll({'metertype': 'Water'});
    debugPrint('123 ${Constants.myLocalDB.get('basicinformation')}');

    List items = Constants.myLocalDB.get('basicinformation');
    bool found = false;
    for(var item in items) {
      if(item['metertype'] == 'Water') {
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

    // if (basicInfo.updatedWater != null && basicInfo.updatedWater!.reading1 != null && basicInfo.updatedWater!.reading2 != null && basicInfo.updatedWater!.description != null ){
    //   reading1Controller.text = basicInfo.updatedWater!.reading1!;
    //   reading2Controller.text = basicInfo.updatedWater!.reading2!;
    //   descriptionsController.text = basicInfo.updatedWater!.description!;
    // }

    basicInfo.fatchToLocalStorage('${basicInfo.updatedWater?.sId}');
    //print('@@savedata${basicInfo.fatchToLocalStorage('${basicInfo.updatedWater?.sId}')}');
   // basicInfo.upd();
    // updatedWaterData = widget.electricityList?.toJson()??{};
    // if (widget.electricityList == null){
    //   if (!updatedWaterData.containsKey('metertype')){
    //      updatedWaterData['metertype'] = 'Electricity';
    //      updatedWaterData['reading1'] = '';
    //      updatedWaterData['reading2'] = '';
    //      updatedWaterData['description'] = '';
    //      updatedWaterData['basic_photos'] = <String>[];
    //   }
    //   // if (!updatedWaterData.containsKey('basic_photos')){
    //   //     updatedWaterData['basic_photos'] = <String>[];
    //   // }

  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    basicInfo.saveToLocalStorage('${basicInfo.updatedWater?.sId}');
    reading1Controller.dispose();
    reading2Controller.dispose();
    descriptionsController.dispose();
    //basicInfo.upd();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return  Scaffold(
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
                  SizedBox(width: 200,),
                  Column(
                    children: [
                      Text(
                        "ID of Equipment",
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
                height: 10,
              ),
              Row(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding:  const EdgeInsets.only(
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
                              onChanged: (s){
                                basicInformation.reading1 = s;
                                basicInfooo.addAll({'reading1': reading1Controller.text});

                                List items = Constants.myLocalDB.get('basicinformation');
                                bool found = false;
                                for(var item in items) {
                                  if(item['metertype'] == 'Water') {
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
                              // onChanged: (s){
                              //   if (basicInfo.updatedWater == null){
                              //     basicInfo.setUpdatedWater(Basicinformation(
                              //       metertype: 'Water',
                              //       reading1: s,
                              //     ));
                              //   }else {
                              //     basicInfo.setUpdatedWater(basicInfo.updatedWater!.copyWith(reading1: s));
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
                                basicInformation.reading2 = s;
                                basicInfooo.addAll({'reading2': reading2Controller.text});

                                List items = Constants.myLocalDB.get('basicinformation');
                                bool found = false;
                                for(var item in items) {
                                  if(item['metertype'] == 'Water') {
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
                              //   if (basicInfo.updatedWater == null){
                              //     basicInfo.setUpdatedWater(Basicinformation(
                              //       metertype: 'Water',
                              //       reading2: s,
                              //     ));
                              //   }else {
                              //     basicInfo.setUpdatedWater(basicInfo.updatedWater!.copyWith(reading2: s));
                              //   }
                              // },
                              decoration: InputDecoration(
                                hintText: 'ID of Equipment ',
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
                height: 15  ,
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
                                basicInformation.description = s;
                                basicInfooo.addAll({'description': descriptionsController.text});

                                List items = Constants.myLocalDB.get('basicinformation');
                                bool found = false;
                                for(var item in items) {
                                  if(item['metertype'] == 'Water') {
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
                              //   if (basicInfo.updatedWater == null){
                              //     basicInfo.setUpdatedWater(Basicinformation(
                              //       metertype: 'Water',
                              //       description: s,
                              //     ));
                              //   }else {
                              //     basicInfo.setUpdatedWater(basicInfo.updatedWater!.copyWith(description: s));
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
              const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Container(
                  width: MediaQuery.of(context).size.shortestSide < 600
                      ? 0.700 * screenWidth
                      : 0.05 * screenWidth,
                  child: const CameraModule(
                    tabName: 'Basics',
                    sideTabName: 'Water',
                  ),
                ),
              ),


            // GetBuilder<BasicInformationController>(
            //     builder: (wc) {
            //       // reading1Controller.text = wc.updatedWater?.reading1??'';
            //       // reading2Controller.text = wc.updatedWater?.reading2??'';
            //       // descriptionsController.text = wc.updatedWater?.description??'';
            //       return
            //         Column(
            //           children: [
            //             Row(
            //               children: [
            //                 Column(
            //                   children: [
            //                     Padding(
            //                       padding:  const EdgeInsets.only(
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
            //                             onChanged: (s){
            //                               basicinformation.reading1 = s;
            //                               basicInfooo.addAll({'reading1': reading1Controller.text});
            //
            //                               List items = Constants.myLocalDB.get('basicinformation');
            //                               bool found = false;
            //                               for(var item in items) {
            //                                 if(item['metertype'] == 'Water') {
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
            //                             // onChanged: (s){
            //                             //   if (basicInfo.updatedWater == null){
            //                             //     basicInfo.setUpdatedWater(Basicinformation(
            //                             //       metertype: 'Water',
            //                             //       reading1: s,
            //                             //     ));
            //                             //   }else {
            //                             //     basicInfo.setUpdatedWater(basicInfo.updatedWater!.copyWith(reading1: s));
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
            //                                 if(item['metertype'] == 'Water') {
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
            //                             //   if (basicInfo.updatedWater == null){
            //                             //     basicInfo.setUpdatedWater(Basicinformation(
            //                             //       metertype: 'Water',
            //                             //       reading2: s,
            //                             //     ));
            //                             //   }else {
            //                             //     basicInfo.setUpdatedWater(basicInfo.updatedWater!.copyWith(reading2: s));
            //                             //   }
            //                             // },
            //                             decoration: InputDecoration(
            //                               hintText: 'ID of Equipment ',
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
            //               height: 15  ,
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
            //                                 if(item['metertype'] == 'Water') {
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
            //                             //   if (basicInfo.updatedWater == null){
            //                             //     basicInfo.setUpdatedWater(Basicinformation(
            //                             //       metertype: 'Water',
            //                             //       description: s,
            //                             //     ));
            //                             //   }else {
            //                             //     basicInfo.setUpdatedWater(basicInfo.updatedWater!.copyWith(description: s));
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
            //             const SizedBox(height: 10,),
            //             Padding(
            //               padding: const EdgeInsets.only(left: 15),
            //               child: Container(
            //                 width: MediaQuery.of(context).size.shortestSide < 600
            //                     ? 0.700 * screenWidth
            //                     : 0.05 * screenWidth,
            //                 child: const CameraModule(
            //                   tabName: 'Basics',
            //                   sideTabName: 'Water',
            //                 ),
            //               ),
            //             ),
            //
            //
            //             // GridView.builder(
            //             //   itemCount: 1 + (basicInfo.updatedWater?.basicPhotos?.length??00),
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
            //             //                         if (basicInfo.updatedWater == null) {
            //             //                           basicInfo.setUpdatedWater(Basicinformation(metertype: 'Water'));
            //             //                         }
            //             //                         if(basicInfo.updatedWater!.basicPhotos == null){
            //             //                           basicInfo.setUpdatedWater(basicInfo.updatedWater!.copyWith(basicPhotos: <String>[]));
            //             //                         }
            //             //                         basicInfo.setUpdatedWater(basicInfo.updatedWater?.copyWith(basicPhotos: List.from([...?basicInfo.updatedWater?.basicPhotos,uploadFile['file']])));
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
            //             //     print('BASIC PHOTOS LENGTH: ${(basicInfo.updatedWater?.basicPhotos?.length??0)} ${basicInfo.updatedWater?.basicPhotos}');
            //             //
            //             //     if (basicInfo.updatedWater != null &&
            //             //         basicInfo.updatedWater!.basicPhotos != null &&
            //             //         basicInfo.updatedWater!.basicPhotos!.isNotEmpty) {
            //             //       if (basicInfo.updatedWater!.basicPhotos![index-1].endsWith('.mp4')){
            //             //         return GestureDetector(
            //             //           onTap: () {
            //             //             Navigator.push(
            //             //               context,
            //             //               MaterialPageRoute(
            //             //                 builder: (context) => VideoPlayerWidget(
            //             //                   videoPath: basicInfo.updatedWater!.basicPhotos![index - 1],
            //             //                 ),
            //             //               ),
            //             //             );
            //             //           },
            //             //           child: Stack(
            //             //             alignment: Alignment.center,
            //             //             children: [
            //             //               VideoPlayerWidget(
            //             //                 videoPath: basicInfo.updatedWater!.basicPhotos![index - 1],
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
            //             //           basicInfo.updatedWater!.basicPhotos![index-1],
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
            //             //   itemCount: updatedWaterData['basic_photos'].length + 1,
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
            //             //                           updatedWaterData['basic_photos'].add(uploadFile['file']);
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
            //             //     if (updatedWaterData['basic_photos'][index-1].endsWith('.mp4')){
            //             //       return GestureDetector(
            //             //         onTap: () {
            //             //           Navigator.push(
            //             //             context,
            //             //             MaterialPageRoute(
            //             //               builder: (context) => VideoPlayerWidget(
            //             //                 videoPath: updatedWaterData['basic_photos'][index - 1],
            //             //               ),
            //             //             ),
            //             //           );
            //             //         },
            //             //         child: Stack(
            //             //           alignment: Alignment.center,
            //             //           children: [
            //             //             VideoPlayerWidget(
            //             //               videoPath: updatedWaterData['basic_photos'][index - 1],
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
            //             //     if (!updatedWaterData['basic_photos'][index-1].endsWith('.mp4')){
            //             //       return Container(
            //             //         padding: const EdgeInsets.all(8.0),
            //             //         decoration: BoxDecoration(
            //             //             border: Border.all(color: Colors.black)
            //             //         ),
            //             //         child: Image.network(
            //             //           updatedWaterData['basic_photos'][index-1],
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






            //
            // GridView.builder(
            //   itemCount: updatedWaterData['basic_photos'].length + 1,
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
            //                           updatedWaterData['basic_photos'].add(uploadFile['file']);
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
            //     if (updatedWaterData['basic_photos'][index-1].endsWith('.mp4')){
            //       return GestureDetector(
            //         onTap: () {
            //           Navigator.push(
            //             context,
            //             MaterialPageRoute(
            //               builder: (context) => VideoPlayerWidget(
            //                 videoPath: updatedWaterData['basic_photos'][index - 1],
            //               ),
            //             ),
            //           );
            //         },
            //         child: Stack(
            //           alignment: Alignment.center,
            //           children: [
            //             VideoPlayerWidget(
            //               videoPath: updatedWaterData['basic_photos'][index - 1],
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
            //     if (!updatedWaterData['basic_photos'][index-1].endsWith('.mp4')){
            //       return Container(
            //         padding: const EdgeInsets.all(8.0),
            //         decoration: BoxDecoration(
            //             border: Border.all(color: Colors.black)
            //         ),
            //         child: Image.network(
            //           updatedWaterData['basic_photos'][index-1],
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
    );
  }
}