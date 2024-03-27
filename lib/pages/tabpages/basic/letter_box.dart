import 'dart:io';

import 'package:camera/camera.dart';
import 'package:fabioo/component/camera/camera.dart';
import 'package:fabioo/component/camera/videoplayback.dart';
import 'package:fabioo/model/inspections_model.dart';
import 'package:fabioo/pages/tabpages/basic/updated_basic_information_data.dart';
import 'package:fabioo/services/apiCalls.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/theme/theme.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../component/camera/camera_modeule.dart';

class LetterBox extends StatefulWidget {
  // Basicinformation? letterBoxList;
  final String id;
  LetterBox({super.key, required this.id});

  @override
  State<LetterBox> createState() => _LetterBoxState();
}

class _LetterBoxState extends State<LetterBox> {
  final BasicInformationController basicInfo = Get.find<BasicInformationController>();
  TextEditingController descriptionsController = TextEditingController();
  // Map<String,dynamic> updatedLetterBoxData = {};

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //
  //   updatedLetterBoxData = widget.letterBoxList?.toJson()??{};
  //   if (widget.letterBoxList == null){
  //     if (!updatedLetterBoxData.containsKey('metertype')){
  //       updatedLetterBoxData['metertype'] = 'LetterBox';
  //       // updatedFacadeData['reading1'] = '';
  //       // updatedFacadeData['reading2'] = '';
  //       updatedLetterBoxData['description'] = '';
  //       updatedLetterBoxData['basic_photos'] = <String>[];
  //     }
  //     if (!updatedLetterBoxData.containsKey('basic_photos')){
  //       updatedLetterBoxData['basic_photos'] = <String>[];
  //     }
  //
  //   }
  //
  //   // updatedFacadeData = {'metertype' : 'Facade'};
  //
  //
  //   // if(widget.letterBoxList !=null){
  //   //   inspectionController.fadeDescriptionsController.text = widget.facadelist!.reading1.toString();
  //   //   // if(widget.facadelist?.basicPhotos != null && widget.facadelist!.basicPhotos! .isNotEmpty){
  //   //   //   for(String bp in widget.facadelist!.basicPhotos!){
  //   //   //     bip.add(BasicInfoPhoto(id: widget.facadelist!.sId!, url: bp ));
  //   //   //   }
  //   //   // }
  //   // }
  //   // else{
  //   //   inspectionController.fadeDescriptionsController;
  //   // }
  //   //
  // }
  //
  // @override
  // void dispose() {
  //   // TODO: implement dispose
  //   super.dispose();
  //   print('FACADE DATA UPDATED');
  //   print(updatedLetterBoxData);
  // }
  // store data hive
  Map basicInfooo = {};
  Basicinformation basicinformation = Basicinformation();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    basicInfooo.addAll({'metertype': 'LetterBox'});
    debugPrint('123 ${Constants.myLocalDB.get('basicinformation')}');

    List items = Constants.myLocalDB.get('basicinformation');
    bool found = false;
    for(var item in items) {
      if(item['metertype'] == 'LetterBox') {
        int index = items.indexOf(item);
        descriptionsController = TextEditingController(text: Constants.myLocalDB.get('basicinformation')[index]['description']);
        found = true;
        break;
      }
    }
    if(!found) {
      descriptionsController = TextEditingController();
    }

    // if (basicInfo.updatedLetterBox != null && basicInfo.updatedLetterBox!.description != null){
    //   descriptionsController.text = basicInfo.updatedLetterBox!.description!;
    // }

    basicInfo.fatchToLocalStorage('${basicInfo.updatedLetterBox?.sId}');
   // print('@@savedata${basicInfo.fatchToLocalStorage('${basicInfo.updatedLetterBox?.sId}')}');
  //  basicInfo.upd();

  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    basicInfo.saveToLocalStorage('${basicInfo.updatedLetterBox?.sId}');
    descriptionsController.dispose();
   // basicInfo.upd();
  }



  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Row(
                children: [
                  Container(
                    width: 477,
                    height: 25,
                    child: const Text(
                      "Description",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Padding(
            // padding: const EdgeInsets.only(left: 15),
            //   child: Row(
            //     children: [
            //       Container(
            //         width: 477,
            //         height: 73,
            //         decoration: BoxDecoration(
            //           borderRadius: BorderRadius.circular(
            //             3 ,
            //           ),
            //           border: Border.all(
            //             color: AppColors.divider,
            //           ),
            //         ),
            //         child: TextFormField(
            //           maxLines: 4,
            //           minLines: 3,
            //           controller: descriptionsController,
            //           onChanged: (s){
            //             updatedLetterBoxData['description'] = s;
            //           },
            //           decoration: InputDecoration(
            //             hintText: 'Write Your Text',
            //             hintStyle: TextStyle(
            //               fontSize: 10,
            //               fontWeight: FontWeight.w400,
            //               color: AppColors.text.withOpacity(
            //                 0.3,
            //               ),
            //             ),
            //             border: InputBorder.none,
            //             contentPadding: const EdgeInsets.only(
            //               left: 10,
            //             ),
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            Padding(
              padding: EdgeInsets.only(left: 0.01 * screenWidth),
              child: Row(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.shortestSide < 600
                        ? 0.59 * screenWidth
                        : 0.05 * screenWidth,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        3,
                      ),
                      border: Border.all(
                        color: AppColors.divider,
                      ),
                    ),
                    child: TextFormField(
                      maxLines: 4,
                      minLines: 3,
                      controller: descriptionsController,
                      onChanged: (s){
                        basicinformation.description = s;
                        basicInfooo.addAll({'description': descriptionsController.text});

                        List items = Constants.myLocalDB.get('basicinformation');
                        bool found = false;
                        for(var item in items) {
                          if(item['metertype'] == 'LetterBox') {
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
                      //   if (basicInfo.updatedLetterBox == null){
                      //     basicInfo.setUpdatedLetterBox(Basicinformation(
                      //       metertype: 'LetterBox',
                      //       description: s,
                      //     ));
                      //   }else {
                      //     basicInfo.setUpdatedLetterBox(basicInfo.updatedLetterBox!.copyWith(description: s));
                      //   }
                      // },
                      decoration: InputDecoration(
                        hintText: 'Write Your Text',
                        hintStyle: TextConstants.subheadingTextStyle1.copyWith(
                          fontSize: 10,
                          color: AppColors.text.withOpacity(0.3,),
                        ),
                        border: InputBorder.none,
                        contentPadding:  EdgeInsets.only(left: 0.01 *screenWidth,),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter Descriptions';
                        }
                        return null;
                      },
                    ),

                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.700 * screenWidth
                    : 0.05 * screenWidth,
                child: const CameraModule(
                  tabName: 'Basics',
                  sideTabName: 'LetterBox',
                ),
              ),
            ),


            // GetBuilder<BasicInformationController>(
            //     builder: (bic) {
            //      // descriptionsController.text = bic.updatedLetterBox?.description??'';
            //       return
            //         Column(
            //           children: [
            //             Padding(
            //               padding: EdgeInsets.only(left: 0.01 * screenWidth),
            //               child: Row(
            //                 children: [
            //                   Container(
            //                     width: MediaQuery.of(context).size.shortestSide < 600
            //                         ? 0.59 * screenWidth
            //                         : 0.05 * screenWidth,
            //
            //                     decoration: BoxDecoration(
            //                       borderRadius: BorderRadius.circular(
            //                         3,
            //                       ),
            //                       border: Border.all(
            //                         color: AppColors.divider,
            //                       ),
            //                     ),
            //                     child: TextFormField(
            //                       maxLines: 4,
            //                       minLines: 3,
            //                       controller: descriptionsController,
            //                       onChanged: (s){
            //                         basicinformation.description = s;
            //                         basicInfooo.addAll({'description': descriptionsController.text});
            //
            //                         List items = Constants.myLocalDB.get('basicinformation');
            //                         bool found = false;
            //                         for(var item in items) {
            //                           if(item['metertype'] == 'LetterBox') {
            //                             int index = items.indexOf(item);
            //                             Constants.myLocalDB.get('basicinformation')[index]['description'] = s;
            //                             found = true;
            //                             break;
            //                           }
            //                         }
            //                         if(!found) {
            //                           Constants.myLocalDB.get('basicinformation').add(basicInfooo);
            //                         }
            //                         debugPrint('///// ${Constants.myLocalDB.get('basicinformation')}');
            //                         // if (basicInfo.updatedFascade == null){
            //                         //   basicInfo.setUpdatedFascade(Basicinformation(
            //                         //     metertype: 'Fascade',
            //                         //     description: s,
            //                         //   ));
            //                         // }else {
            //                         //   basicInfo.setUpdatedFascade(basicInfo.updatedFascade!.copyWith(description: s));
            //                         // }
            //                       },
            //                       // onChanged: (s){
            //                       //   if (basicInfo.updatedLetterBox == null){
            //                       //     basicInfo.setUpdatedLetterBox(Basicinformation(
            //                       //       metertype: 'LetterBox',
            //                       //       description: s,
            //                       //     ));
            //                       //   }else {
            //                       //     basicInfo.setUpdatedLetterBox(basicInfo.updatedLetterBox!.copyWith(description: s));
            //                       //   }
            //                       // },
            //                       decoration: InputDecoration(
            //                         hintText: 'Write Your Text',
            //                         hintStyle: TextConstants.subheadingTextStyle1.copyWith(
            //                           fontSize: 10,
            //                           color: AppColors.text.withOpacity(0.3,),
            //                         ),
            //                         border: InputBorder.none,
            //                         contentPadding:  EdgeInsets.only(left: 0.01 *screenWidth,),
            //                       ),
            //                       validator: (value) {
            //                         if (value!.isEmpty) {
            //                           return 'Please enter Descriptions';
            //                         }
            //                         return null;
            //                       },
            //                     ),
            //
            //                   ),
            //                 ],
            //               ),
            //             ),
            //             const SizedBox(
            //               height: 15,
            //             ),
            //             Padding(
            //               padding: const EdgeInsets.only(left: 15),
            //               child: Container(
            //                 width: MediaQuery.of(context).size.shortestSide < 600
            //                     ? 0.700 * screenWidth
            //                     : 0.05 * screenWidth,
            //                 child: const CameraModule(
            //                   tabName: 'Basics',
            //                   sideTabName: 'LetterBox',
            //                 ),
            //               ),
            //             ),
            //
            //
            //             // GridView.builder(
            //             //   itemCount: 1 + (basicInfo.updatedLetterBox?.basicPhotos?.length??00),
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
            //             //                         if (basicInfo.updatedLetterBox == null) {
            //             //                           basicInfo.setUpdatedLetterBox(Basicinformation(metertype: 'LetterBox'));
            //             //                         }
            //             //                         if(basicInfo.updatedLetterBox!.basicPhotos == null){
            //             //                           basicInfo.setUpdatedLetterBox(basicInfo.updatedLetterBox!.copyWith(basicPhotos: <String>[]));
            //             //                         }
            //             //                         basicInfo.setUpdatedLetterBox(basicInfo.updatedLetterBox?.copyWith(basicPhotos: List.from([...?basicInfo.updatedLetterBox?.basicPhotos,uploadFile['file']])));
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
            //             //     print('BASIC PHOTOS LENGTH: ${(basicInfo.updatedLetterBox?.basicPhotos?.length??0)} ${basicInfo.updatedLetterBox?.basicPhotos}');
            //             //
            //             //     if (basicInfo.updatedLetterBox != null &&
            //             //         basicInfo.updatedLetterBox!.basicPhotos != null &&
            //             //         basicInfo.updatedLetterBox!.basicPhotos!.isNotEmpty) {
            //             //       if (basicInfo.updatedLetterBox!.basicPhotos![index-1].endsWith('.mp4')){
            //             //         return GestureDetector(
            //             //           onTap: () {
            //             //             Navigator.push(
            //             //               context,
            //             //               MaterialPageRoute(
            //             //                 builder: (context) => VideoPlayerWidget(
            //             //                   videoPath: basicInfo.updatedLetterBox!.basicPhotos![index - 1],
            //             //                 ),
            //             //               ),
            //             //             );
            //             //           },
            //             //           child: Stack(
            //             //             alignment: Alignment.center,
            //             //             children: [
            //             //               VideoPlayerWidget(
            //             //                 videoPath: basicInfo.updatedLetterBox!.basicPhotos![index - 1],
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
            //             //           basicInfo.updatedLetterBox!.basicPhotos![index-1],
            //             //         ),
            //             //       );
            //             //     }
            //             //     return Container(color: Colors.red, child: Text(index.toString()),);
            //             //   },
            //             // ),
            //           ],
            //         );
            //     }
            // ),

          ],
        ),
      ),
    );
  }
}